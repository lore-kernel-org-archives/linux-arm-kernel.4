Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6AA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hoYIVguG;
	dkim=pass (1024-bit key, unprotected) header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=PzLZdAdU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o0LOFgtFCbxWDJ/Nqldu2bnIzheIoOTjuyBNHB/JTyk=; b=hoYIVguGCk1KG9Vt8/kNMrnoSN
	zeCAjg/CRVMx/S6c0yCJkPC1GfaIE6lUfTu+BvpV724Gbpe8f6xcWD1eezpwF5wYJccETRjv/KyRc
	30nPBN3RQbawAxf/UpljjKxYJiMHvztgSGg4vqRYUq/oQ4+gJvAAy/u1scwIXxxH1CfPRpiimso1C
	fHwmxdrv5SdzLXaiKhZaIyi9s5tjoRDVQW4b7/fE1NAN4xYslxESseVX7oFJj3RaWlY+9Rz8OuGG3
	oMmAOfv9bn7zNtTeLf6L7aJAftQnwpu1uvsHM+3KkShifR5BgM2hDD/pQmFZvWX5ioTrZ6J5GYxZw
	cLOU3s2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuCN-0000000D2xm-1aEO;
	Wed, 02 Dec 2026 23:57:19 +0000
Received: from zinan.dashjr.org ([2001:470:88ff:2f::1])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuCK-0000000D2ve-1VH2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:57:18 +0000
Received: from [1.2.3.4] (redacted.redacted [1.2.3.4])
	(Authenticated sender: mailrelay)
	by zinan.dashjr.org (Postfix) with ESMTPSA id 4E49238B022B;
	Wed,  2 Dec 2026 23:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dashjr.org; s=zinan;
	t=1796255829; bh=Vd05YqKLgyr+pJN5GO62tUrm6XfPA6TRpxuzy5Ajxz8=;
	h=Date:To:Cc:From:Subject;
	b=PzLZdAdU8EuMKjIJF5b3L7Bkh4EDXq5JRtB2CTBwugoYpdLALYfyDYXyThviRoGm3
	 iWwRVtdRccqepIxXEuejtGJFF9DqbXK7XWFrGwfBYB0pG9UgOCHpIPgpdWH/HostKE
	 GNxRBfnsaxp+Zg+9AzyQvf4c4w5qB4z9S8aoQda8=
X-Hashcash: 1:23:261202:maxime.chevallier@bootlin.com::9ta8hMAOlERtLYoF:PJ3C
X-Hashcash: 1:23:261202:netdev@vger.kernel.org::1pAOzolZw9qSIi4j:ehMS
X-Hashcash: 1:23:261202:andrew+netdev@lunn.ch::kxMgAZe9dlAE5p/P:CpCU
X-Hashcash: 1:23:261202:davem@davemloft.net::nADrVWN2KXCkkZ0V:krzt
X-Hashcash: 1:23:261202:edumazet@kernel.org::exmDMVdjqcCAoUb7:kZC0
X-Hashcash: 1:23:261202:kuba@kernel.org::M0cdRO/4KybsEa8r:/Fq
X-Hashcash: 1:23:261202:pabeni@redhat.com::Ca7TPbuKDfJ6SGKT:KbSW
X-Hashcash: 1:23:261202:willemb@google.com::pSByxX+LBfz2q4Lb:m+tc
X-Hashcash: 1:23:261202:horms@kernel.org::RZgKNh6xLeRt09aT:dwfH
X-Hashcash: 1:23:261202:leitao@debian.org::3R80CdTL26vyVaWv:BLsI
X-Hashcash: 1:23:261202:gustavold@gmail.com::SwnCCioch2ND8srw:e5XN
X-Hashcash: 1:23:261202:mcoquelin.stm32@gmail.com::oIrdrGCtoeaQyl2Q:VsDE
X-Hashcash: 1:23:261202:alexandre.torgue@foss.st.com::MYsa31yf4=VTrEnp:JWuP
X-Hashcash: 1:23:261202:linux-stm32@st-md-mailman.stormreply.com::u2nPbJGZsUh2nvz4:lDAi
X-Hashcash: 1:23:261202:linux-arm-kernel@lists.infradead.org::JjOM+yFGuF=nWHzv:ijQc
X-Hashcash: 1:23:261202:stable@vger.kernel.org::K17UM/Ihj2Dnz699:+Df
Message-ID: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
Date: Wed, 2 Dec 2026 18:56:15 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Language: en-US, en-GB
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Breno Leitao <leitao@debian.org>, Gustavo Luiz Duarte <gustavold@gmail.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
From: Luke Dashjr <luke@dashjr.org>
Subject: [PATCH net 0/1] net: stmmac: use plain TX queue lock in the NAPI poll
 path
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_155716_723949_E83D7733 
X-CRM114-Status: GOOD (  25.43  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netconsole over an stmmac interface can self-deadlock the CPU during early
boot. The patch is confined to
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c.

netpoll may run a device NAPI ->poll() callback with hard IRQs disabled 
while
it holds that NAPI's poll owner. netconsole takes this path when a transmit
does not complete immediately: __netpoll_send_skb() retries through
netpoll_poll_dev(), which claims napi->poll_owner and runs the driver TX 
poll
with a zero budget. stmmac_tx_clean() then releases its TX queue lock 
with the
BH-enabling __netif_tx_unlock_bh(), whose local_bh_enable() runs a pending
NET_RX_SOFTIRQ inline. That softirq reaches netpoll_poll_lock() on the same
NAPI and the same CPU that still owns it, and spins forever. On a box whose
only recovery channel is early netconsole, this is unrecoverable.

The path, verified from source:

     netpoll_send_skb()                        local_irq_save()
       __netpoll_send_skb() lockdep_assert_irqs_disabled()
         netpoll_poll_dev()
           poll_napi()  cmpxchg(napi->poll_owner, -1, cpu)
             poll_one_napi()                   napi->poll(napi, 0)
               stmmac_napi_poll_tx(budget=0)
                 stmmac_tx_clean(budget=0)
                   __netif_tx_lock_bh() ... __netif_tx_unlock_bh()
                                              -> local_bh_enable()
                                                 -> __local_bh_enable_ip()
                                                    do_softirq()   [IRQs 
still off]
  net_rx_action()
                                                        napi_poll()
  netpoll_poll_lock()  <-- spins

netpoll_poll_lock() (include/linux/netpoll.h) is an unbounded same-CPU
busy-wait:

     while (cmpxchg(&napi->poll_owner, -1, owner) != -1)
             cpu_relax();

__local_bh_enable_ip() only requires !in_interrupt() (it does not 
require IRQs
enabled), so do_softirq() runs while poll_owner == cpu; irqs_disabled() does
not imply in_interrupt().

The bug reproduces on vanilla mainline (7.4-rc5, arm64, nr_cpus=1,
preempt=none) with no kernel harness. The only non-mainline piece is a 
local,
test-only tweak to QEMU's npcm_gmac device model that defers the 
TX-completion
interrupt by NPCM_TX_DELAY_NS nanoseconds, emulating real DMA/interrupt
latency; 0 restores stock behaviour, and no QEMU code is part of this
submission. The instrument is a few lines in npcm_gmac.c:

     /* LOCAL TEST INSTRUMENT -- NOT FOR UPSTREAM */
     if (!gmac->tx_delay_ns) {
             gmac->regs[R_NPCM_DMA_STATUS] |= NPCM_DMA_STATUS_TI;
             gmac_update_irq(gmac);
             return;
     }
     if (!gmac->tx_done_pending) {
             gmac->tx_done_pending = true;
             timer_mod(gmac->tx_done_timer,
                       qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) + 
gmac->tx_delay_ns);
     }

Booting mainline with the console on the extended netconsole,

     NPCM_TX_DELAY_NS=200000 qemu-system-aarch64 -M npcm845-evb -m 1G \
       -nographic -no-reboot -smp 4 -kernel arch/arm64/boot/Image \
       -initrd initramfs.cpio.gz \
       -dtb arch/arm64/boot/dts/nuvoton/nuvoton-npcm845-evb.dtb \
       -nic user,model=npcm-gmac \
       -append "console=ttyS0,115200 earlycon=uart,mmio32,0xf0000000 \
                nr_cpus=1 maxcpus=1 loglevel=8 ignore_loglevel \
                netconsole=+r6665@10.0.2.15/eth0,6666@10.0.2.2/"

stalls right after "netconsole: network logging started" in 17 of 20 boots,
with the CPU spinning in netpoll_poll_lock(). With this fix, 20 of 20 boots
reach /init. A 10 us deferral is already enough to hang 8 of 12 unpatched
boots, well within real hardware's completion/coalescing latency. GDB shows
the outer context (the netconsole console thread, hard IRQs off, 
transmit not
complete):

     netpoll_send_udp() -> netpoll_send_skb() -> __netpoll_send_skb()
       -> netpoll_poll_dev() -> poll_napi() -> poll_one_napi()
       -> stmmac_napi_poll_tx(budget=0) -> stmmac_tx_clean(budget=0)

and the nested softirq that cannot make progress, spinning on a
napi->poll_owner equal to this CPU (poll_owner == 0):

     netpoll_poll_lock   include/linux/netpoll.h:76   (spinning)
     napi_poll           net/core/dev.c:8064
     net_rx_action       net/core/dev.c:8223
     __do_softirq        kernel/softirq.c:703
     ____do_softirq      arch/arm64/kernel/irq.c:78

A deterministic test object drives the identical path on demand: it 
stops the
TX queue, schedules the TX NAPI, disables hard IRQs and calls the exported
netpoll_poll_dev() -- exactly what __netpoll_send_skb() does after a failed
transmit. 20/20 unpatched boots hung; 20/20 with the fix survived and 
reached
/init.

The bug was first noticed on a downstream, forked kernel: a 
6.12.112-based tree
carrying out-of-tree iMAPx910 support (CONFIG_PREEMPT_NONE, HZ=100, single
CPU), booted under a custom QEMU model of that SoC
(hw/arm/imapx910-hs5.c + hw/net/imapx910-dwmac.c, which emulates deferred TX
completion via TX coalescing). Neither the SoC nor that machine model 
exists in
mainline; that deployment simply hit the race first, and the bug is not
fork-specific -- it reproduces on mainline as described above. An unpatched
image stalled in 2/12 and 3/12 ordinary boots, immediately after the 
built-in
extended netconsole console registered and replayed the printk backlog. The
discoverer's GDB sample decoded the interrupted task stack to
netpoll_poll_dev() -> stmmac_napi_poll_tx() -> stmmac_tx_clean() ->
__local_bh_enable_ip(), with napi->poll_owner == 0. No physical iMAPx910
hardware was involved, and no physical-hardware reproduction of this bug is
known.

All boots use QEMU npcm845-evb (-smp 4, guest constrained to one CPU via
nr_cpus=1 maxcpus=1), a mainline 7.4-rc5 arm64 build 
(CONFIG_PREEMPT_DYNAMIC,
HZ=250, STMMAC_ETH=y, NETCONSOLE=y, NETPOLL=y, FRAME_POINTER=y), extended
netconsole enabled on the cmdline. "defer" is the local QEMU TX-completion
delay (NPCM_TX_DELAY_NS, ns):

     Kernel                                 defer      boots  result
     mainline, unpatched                    0 (stock)  12 12/12 booted 
to /init
     mainline, unpatched                    10 us      12      8/12 hung 
in netpoll_poll_lock
     mainline, unpatched                    50 us      12 10/12 hung
     mainline, unpatched                    100 us     12 11/12 hung
     mainline, unpatched                    200 us     20 17/20 hung
     mainline + this fix                    200 us     20 20/20 reached 
/init
     mainline + this fix                    1 ms       12 12/12 reached 
/init
     deterministic trigger, unpatched       0          20 20/20 hung
     deterministic trigger, with this fix   0          20 20/20 reached 
/init

The fix drops the BH disable/enable from stmmac_tx_clean(), which is 
only ever
called from the two NAPI poll callbacks. Those always run with BHs already
disabled -- softirq, the threaded-NAPI kthread (local_bh_disable() around
->poll()), or netpoll with hard IRQs off -- so the plain lock neither 
allows a
softirq inside the callback nor changes any other path, and it is the same
plain lock that HARD_TX_LOCK and other poll callbacks already use. The fix
belongs in the driver rather than netpoll: netpoll legitimately runs a 
driver
poll with the NAPI owned and IRQs off, and it is the driver's unlock helper
that re-enables BHs from inside that poll. No functional TX/RX change.

The same class of bug was fixed the same way in the USB CDC drivers, cdc_ncm
(commit 108ca34cf4b4, "net: usb: cdc_ncm: don't enable BHs in tx_fixup under
netpoll") and cdc_mbim: there a _bh unlock reached by netpoll with IRQs 
off ran
softirqs inside the netpoll-held section, and the fix was to use the 
plain lock
because every caller already has BHs or IRQs off.

Neither test aid is part of the submission: the QEMU npcm_gmac TX 
deferral is
a local test-only change (not intended for upstream), and hs5_trigger.c is a
test harness only. The submitted patch touches only stmmac_main.c.

The Fixes: tag names the commit that introduced the offending lock 
choice, in
line with the recent cdc_ncm/cdc_mbim fix, whose Fixes: likewise points 
at the
driver commit that added the _bh lock to the affected function (for cdc_ncm,
c84ff1d6dff3). 8fce33317023 ("net: stmmac: Rework coalesce timer and fix
multi-queue races") did two things in one commit: it moved stmmac_tx_clean()
from the coalesce timer into the NAPI poll (__napi_schedule()), and 
changed the
plain netif_tx_lock() to the BH-enabling __netif_tx_lock_bh(...). Before 
it the
TX cleanup never ran in a netpoll-owned poll and used a non-BH lock, so the
self-deadlock was unreachable; after it the driver's poll re-enabled BHs 
under
netpoll. That change is what this patch reverts the lock choice of. The 
netpoll
side of the hazard is older than the current poll_owner implementation --
89c4b442b78b ("netpoll: more efficient locking") only replaced a 
non-recursive
spin_lock with the cmpxchg() loop, and the same-CPU re-entry hangs 
either way
-- so the driver-side commit is the sensible anchor rather than a netpoll
commit.

The change is two lines with byte-identical hunk context on every active
stable tree, so it applies as-is from 6.1.y up. Verified with git am, git
apply and GNU patch against v7.3.7, v6.18.66, v6.12.120, v6.6.163 and
v6.1.193 (each yields the tag plus exactly the two-line change; only the 
line
offsets shift). The stmmac_tx_clean() signature on 6.1.y/6.6.y lacks the 
newer
bool *pending_packets argument, but that signature appears only in the hunk
header, which patch tools ignore. Cc: stable@vger.kernel.org is set so the
stable team can pick it up.

This bug was found by an AI code review assistant (GPT-6.2-Sol, high
reasoning effort); its guardrails refused a follow-up request to help
prepare the report, so a second AI assistant, DeepSeek V4.1 Flash (high
reasoning), produced the source analysis, the reproducer, the arm64 build,
boot and GDB testing, and this write-up. I reviewed the change and its
evidence and certify it with the Signed-off-by in the patch.

The patch is the only artifact sent to the list. Supporting notes (a
deterministic reproducer and a source/policy audit), plus the out-of-tree
iMAPx910 Linux port and the QEMU machine and NIC models behind the original
observation, are available on request.

Signed-off-by: Luke Dashjr <luke-jr+git@utopios.org>

Luke Dashjr (1):
   net: stmmac: use plain TX queue lock in the NAPI poll path

  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 4 ++--
  1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.43.0



