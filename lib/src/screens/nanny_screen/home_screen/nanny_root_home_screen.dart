

// class NannyRootHomeScreen extends StatefulWidget {
//   const NannyRootHomeScreen({
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<NannyRootHomeScreen> createState() => _NannyRootHomeScreenState();
// }

// class _NannyRootHomeScreenState extends State<NannyRootHomeScreen> {
//   bool isAllocatedStatus = false;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       checkAllocation();
//     });
//   }

//   checkAllocation() async {
//     print("check");
//     BottomProvider provider =
//         Provider.of<BottomProvider>(context, listen: false);
//     Provider.of<HomeProvider>(context, listen: false)
//         .getNannyDetails(context: context);

//     isAllocatedStatus = await provider.checkAllocated();
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<HomeProvider>(builder: (context, provider, _) {
//       return provider.isLoading
//           ? Loader()
//           : SizedBox(
//               child: isAllocatedStatus ? HomeScreen() : NoAllocationScreen(),
//             );
//     });
//   }
// }
