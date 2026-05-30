import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../cubit/branches_cubit.dart';
import '../cubit/branches_state.dart';
import '../../domain/entities/branch_entity.dart';

class BranchesView extends StatefulWidget {
  const BranchesView({super.key});

  @override
  State<BranchesView> createState() => _BranchesViewState();
}

class _BranchesViewState extends State<BranchesView> {
  @override
  void initState() {
    super.initState();
    context.read<BranchesCubit>().getBranches();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20, left: 15, right: 15),
            decoration: BoxDecoration(
              color: const Color(0xFF1E88E5),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(35),
                bottomLeft: Radius.circular(35),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.reply, color: Colors.white, size: 30), // Share/Reply icon
                Text(
                  "branches".tr(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          Expanded(
            child: BlocBuilder<BranchesCubit, BranchesState>(
              builder: (context, state) {
                if (state is BranchesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BranchesSuccess) {
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    itemCount: state.branches.length,
                    itemBuilder: (context, index) {
                      return _BranchCard(branch: state.branches[index]);
                    },
                  );
                } else if (state is BranchesError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchCard extends StatelessWidget {
  final BranchEntity branch;
  const _BranchCard({required this.branch});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.storefront_outlined, size: 50, color: Colors.black87),
              ),
              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (branch.mainBranch == true)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Text(
                          "Main Branch",
                          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    Text(
                      branch.arabicName ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      branch.address ?? "",
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                      textAlign: TextAlign.right,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),

              InkWell(
                onTap: () => _openMap(branch.latitude, branch.longitude),
                child: const Icon(Icons.location_on, size: 40, color: Colors.black87),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              _buildContactItem(
                icon: Icons.chat_outlined,
                value: branch.whatsApp ?? "",
                color: Colors.green,
                onTap: () => _launchURL("whatsapp://send?phone=${branch.whatsApp}"),
              ),

              _buildContactItem(
                icon: Icons.phone_in_talk_outlined,
                value: branch.mobile ?? "",
                color: Colors.blue,
                onTap: () => _launchURL("tel:${branch.mobile}"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          const SizedBox(width: 8),
          Icon(icon, color: color, size: 24),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    debugPrint("Launch URL: $url");
  }

  Future<void> _openMap(double? lat, double? lng) async {
    if (lat != null && lng != null) {
      final String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";
      await _launchURL(googleMapsUrl);
    }
  }
}
