# 06 — Final verification and submission

Status: pending. Do not generate the final signature before configuration is finished.

## Final evaluation checks

- [ ] Verify all mandatory requirements against subject v5.2.
- [ ] Verify the bonus services and partition layout.
- [ ] Verify services and firewall after reboot.
- [ ] Verify sudo, password policy, SSH, AppArmor and monitoring.
- [ ] Update README status and describe actual design choices and AI usage.
- [ ] Shut down the guest cleanly.
- [ ] Ensure no snapshots exist at the start of evaluation.

## Generate SHA-1 signature (HOST)

Run only after the VM is fully powered off. Adjust the path if the disk name differs.

```bash
VM_DISK="$HOME/VirtualBox VMs/Boorn2beroot/Boorn2beroot.vdi"
sha1sum "$VM_DISK" | awk '{print $1}' > signature.txt
cat signature.txt
```

Keep a separate, safe copy of the final disk if storage permits, so the original signed state can be restored for evaluation. Do not boot or modify the signed disk before verifying the signature. A boot can change the hash.

## Final repository

Create a separate submission repository containing only the required root files:

```text
README.md
signature.txt
```

Do not submit this personal `guide/` directory, VDI, ISO, logs, VM snapshots or credentials. Update README guide links or replace them with a short self-contained setup summary when preparing the final submission.

Follow the subject's snapshot rules: no snapshots at the beginning of each evaluation; the dedicated evaluation snapshot is created and deleted during the defense as instructed.
