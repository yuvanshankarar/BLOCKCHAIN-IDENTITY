const contractAddress = "0xd9145CCE52D386f254917e481eB44e9943F39138";
const abi = [
  "function registerIdentity(string,string)",
];

async function register() {
    if (!window.ethereum) {
        alert("Install MetaMask");
        return;
    }

    const provider = new ethers.BrowserProvider(window.ethereum);
    const signer = await provider.getSigner();

    const contract = new ethers.Contract(
        contractAddress,
        abi,
        signer
    );

    const document = document.getElementById("doc").value;

    // simple hash
    const hash = ethers.keccak256(
        ethers.toUtf8Bytes(document)
    );

    const tx = await contract.registerIdentity(
        hash,
        "IPFS_HASH_HERE"
    );

    await tx.wait();
    document.getElementById("result").innerText =
        "Identity Registered Successfully ✅";
}
