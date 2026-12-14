Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6F1606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PEFsdEMR;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FmFpI4tJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SJHjIZmDCWqJLRUTzf2IsYQdErXn3k7KNfoCYqG6gbM=; b=PEFsdEMRpLHrT+YD6Oz0nn12Zz
	NgWfLHpYOY/pYjfRRVDgl19YRXnYLPmCMShSNTC0lGDMeu4xxqKt9lOLlOgFVIQmc7rlQJxgZWP0m
	amymHJikB4/9JMn8Q11JZXgQDoSVQ+yM7vb4xlz8ZYo1acBKjLs/n6/+x+Hz2F0TTLD6fT3OwEQJo
	tIn7G46Mmw6HAF4v8TsSKOyenreGZ586WNpdQ8l9An4myqKfpgkGRU6Q/D9aJ3yF9mM+f3r0qEjA9
	2E0C2ZMYeRz9IxpfYQVhoJbYMmVX/qN2wMgHWIyBYD5DJk5981SaSVSsr9w+yC3mcSMGTqKpbAEwn
	qLkiKEjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdENZ-000000091zy-1KKJ;
	Mon, 14 Dec 2026 22:18:45 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdENV-000000091zX-3I92;
	Mon, 14 Dec 2026 22:18:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=SJHjIZmDCWqJLRUTzf2IsYQdErXn3k7KNfoCYqG6gbM=; b=FmFpI4tJAxRCisjOAWsSbcXE6P
	J62b5/DI4Tbfz2vvX197ti3+B/QOOwoBdtVEb5DQrOpv7K6UjwYJQx7ehj5sPDCbs+gR48vEUoVKz
	GuAYDdgd3FbrLXUYktqOcgCEd9z5ub1+/jWiy/aQR9gPvo7MHcJoc8LANjTuGvdCkXkDlg2N15Ak2
	6B86mqNG25J+iAAzil8AYGxXxMMSxAQfqmx280/Q6O4IImWZ96lXj4LQ4h0xtumRfeMe7f6eu3fHy
	eQU0PGwSiKXlcfbKh3rgMGBg7Z157atrGfGUZMiCiUqO6Nj8muMdEbEYDUST0d8l/zquuwprpX8JX
	h7Amw9Tw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Ulf Hansson <ulfh@kernel.org>, Nikolay Vostrikov <anergo@gmail.com>,
 Finley Xiao <finley.xiao@rock-chips.com>
Cc: Jonas Karlman <jonas@kwiboo.se>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
Date: Mon, 14 Dec 2026 23:18:26 +0100
Message-ID: <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
In-Reply-To: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_141841_924807_3C5BF18B 
X-CRM114-Status: GOOD (  37.70  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

[adding Finley and Shawn, especially as Shawn was requesting
 internal information back in the other thread]

Am Montag, 14. Dezember 2026, 16:59:52 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Nikolay Vostrikov:
> On the NanoPi NEO3 Plus, the kernel can take a synchronous external
> abort while genpd tries to idle the VO bus during boot. The fault
> occurs in the MMIO read while polling for the idle acknowledgment.
> This prevents the board from reaching userspace.
>=20
> VO on RK3528 is an idle-only domain. Keep it active with
> GENPD_FLAG_ALWAYS_ON and leave the other domains unchanged.
>=20
> If firmware left the bus idle, bring it up before registering the
> domain. Do this before setting up the QoS buffers so that the first
> power-on cannot restore register values that were never saved.
> Check the return value of pm_genpd_init() before publishing the
> domain, as genpd rejects an always-on domain that is still off.
>=20
> Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
> ---
> Hi Ulf, Heiko and Jonas,
>=20
> I can reproduce an early boot failure on a NanoPi NEO3 Plus
> (RK3528A, PCB 2601) with both v7.4-rc7 and OpenWrt on Linux 6.18.67.
> With VO kept active, the board reached userspace on every attempt.
>=20
> Is there a VO consumer that needs to hold a reference across probe
> deferral? Would it make sense to try clearing GENPD_FLAG_NO_STAY_ON
> for VO first? This workaround keeps VO active on all RK3528 boards
> even with no users. I have only tested this board and have not measured
> the power cost. The cause of the abort is still unclear.
>=20
> I booted from microSD with U-Boot 2026.10. Within each pair I used
> the same DTB and kernel command line. A keeps VO active. B uses the
> kernel's normal VO policy. Each successful series includes one warm
> reboot with a USB SSD attached. The counts are boots to userspace.
>=20
>   Kernel                    A (VO kept active)    B (unchanged VO)
>   v7.4-rc7                         5/5                  0/3
>   OpenWrt, Linux 6.18.67           4/4                  0/3
>=20
> For v7.4-rc7 I used the same arm64 config and BusyBox rootfs for
> both kernels. B was built from unmodified v7.4-rc7. A had only the
> VO change. The board DTS came from the Rockchip v7.5-armsoc/dts64
> branch with a separate change titled "arm64: dts: rockchip: Fix USB
> Type-A wiring on NanoPi NEO3 Plus". Both pairs used DWC3 in host
> mode with phy-supply on usb2phy_otg.
>=20
> All three v7.4-rc7 failures occurred about 149 ms into boot. Here
> are selected lines from the first failure, with timestamps omitted.
>=20
>   Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
>   SError Interrupt on CPU2, code 0x00000000bf000000 -- SError
>   Workqueue: events_unbound deferred_probe_work_func
>   pc : __srcu_read_unlock+0x8/0x44
>   lr : reset_control_assert+0x80/0x1f8
>   Kernel panic - not syncing: Asynchronous SError Interrupt
>=20
> The PC and LR above are from the subsequent asynchronous SError.
> The log has no call trace for the initial abort on v7.4-rc7.
>=20
> On 6.18.67 the second failed boot captured the synchronous abort
> in the genpd power-off worker. Selected lines from that boot follow.
>=20
>   Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
>   Workqueue: pm genpd_power_off_work_fn
>   pc : regmap_mmio_read32le+0x8/0x20
>   Call trace:
>    regmap_mmio_read32le+0x8/0x20 (P)
>    _regmap_bus_reg_read+0x6c/0xb0
>    _regmap_read+0x60/0xe0
>    regmap_read+0x4c/0x80
>    rockchip_pmu_set_idle_request+0x84/0x170
>    rockchip_pd_power+0x134/0x59c
>    rockchip_pd_power_off+0x1c/0x80
>    genpd_power_off.part.0+0x1d8/0x2e0
>    genpd_power_off+0x48/0x60
>    genpd_power_off_work_fn+0x34/0x60
>=20
> On v7.4-rc7 with the change, genpd reported VO on after boot and
> again after 30 seconds in all five runs. I tested USB hotplug at
> 480 and 5000 Mbit/s and read 64 MiB from the SSD before and after
> the warm reboot. On OpenWrt I also tested boot and sysupgrade with
> both ext4 and SquashFS images.
>=20
> This RFC is based on linux-pm/next at c27fbf5a02c3. I built the
> driver for arm64 with W=3D1 on that tree and on v7.4-rc7. The driver
> edits are identical apart from patch context. I have not booted
> linux-pm/next on the board.
>=20
> I used OpenAI Codex to help analyze the UART traces, draft this
> workaround and commit message, and compare the A/B results.
>=20
> A similar issue was reported on the NanoPi Zero2 [1].
>=20
> [1] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html
>=20
> Thanks,
> Nikolay

Please trim down LLM texts.

Thanks for linking the other thread, especially the part in there
that this is related to the quality of service blocks.

Instead of changing the driver, could you first check what happens
when you drop the pm_qos from the node entry in rk3528.dtsi and if
that brings back the domain into a working state, can you check if
anything changes when you add back individual qos blocks one by one?

Also we might just miss enabling clocks for the domain, when accessing
the qos blocks, I guess. I.e. right now the idle-only blocks do not
declare clocks that would get enabled on power-domain operations.


I hope I'll find some time to take a look into what happens here.
But I would really like to _not_ just add bandaids - like this does.


Thanks
Heiko




