Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8467606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zk9kLoqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cAZ8nARJNShdSh/A98dyq86HZ7ZOa2wL3Qc0ezfuM7w=; b=zk9kLoqpKXBf5T
	v22hfHXiuBCnfFkQw+F0bD2eokbwN/uG4pJF4Rr+Z0pbzlaSWQynqm76SBsCp3ZIsnXLnOYQTKruJ
	fsXPrZ3pRQcdYkZtzIg9w9Vf/XAcSxMYaMwmK9vuq4B9IxeNbAr4WXuntFWs9YF0PCLG9iQkYPgHT
	T91aJSfTeK0QWqqXLB6id4Sd8RSJSfUh+oK6O6+lkdeh0PGCxd4TbC31SHdVGX2yscm6CpayuybpV
	K33hjjrqypQewo/lFVxVKISivuxpvMg2tMldJlTcL+zfuuML9SRX7hjX142JN3yodUHlM2pCe9BeF
	QqNI4GyZvPugME8QxzxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIfc-0000000CHDH-3CbT;
	Wed, 09 Dec 2026 14:29:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIfc-0000000CHD6-00KX;
	Wed, 09 Dec 2026 14:29:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2439E62329;
	Wed,  9 Dec 2026 14:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2B61F0092B;
	Wed,  9 Dec 2026 14:29:17 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC v3 0/6] PCI: rockchip-host: Handle unavailable
 downstream config space
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Matt Thompson <matt@boondocker.io>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
In-Reply-To: <20261116-rfc-b4-v3-0-0bf052b68f2a@boondocker.io>
References: <20261116-rfc-b4-v3-0-0bf052b68f2a@boondocker.io>
Date: Wed, 09 Dec 2026 19:59:13 +0530
Message-Id: <179682655322.82809.11468893099375351277.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2604;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=hPVZXBRv82PH+Xnu+ttRNBM9R7ZQOZ/2vWRZ+5WVwKg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGWW8yXeIx/A3V182B+49fRWrq9zD33tInd9jT
 vEkFWKSFL+JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxllvAAKCRBVnxHm/pHO
 9YPyCACFmRy6rArs2U9klubW64s5EEgOW0SbtzVlpnIuvrCVqqv5ZLCn8kxnAtlSKIrGkLxoqeq
 TFmR8fCUS9jhi18TnKtmy+L0p/9jaPLU65SUa3TwoPY76+Fj8pFlRyI+F3NpWiHvI/luRRFMVgM
 BUKZG4f0Op2K1ocgrFhKLa8IRDMo4jBYEg6A0B/souzNSXoIDyHFs1ToaF7xSPz7RZrGA0eTwvS
 uZgB0EQwiD12a7Jm22n7G3tAAoV2RlSWmnlkcNN8VZ7b+KI6mwOdpXNSxEsOdRQhgTSg0n9Heuk
 xtbjYs/r4p1+hs3eQwaGdmP4VXGMEWOFnavdgAuOf9HPuQ2P
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-16 02:35 -0700, Matt Thompson wrote:
> On a RockPro64 v2.1 with a Kintex-7 FPGA endpoint, a downstream vendor
> ID read during a PCI rescan raised a synchronous external abort
> (ESR 0x96000210). The rescan task exited with IRQs disabled and the
> watchdog reported a lockup.
> 
> Patches 1 through 3 retain the downstream link check, the guarded
> arm64 read fixup, and the AXI link-down latch handling. The fixup
> handles current-EL synchronous external read aborts at the annotated
> instructions.
> 
> Testing repeated re-enable, retrain, and rescan exposed three further
> failures:
> 
> - PCI runtime resume replayed a saved Link Disable bit after userspace
>   cleared it. Patch 4 resumes the port before a sysfs write to Link
>   Control while holding the configuration access runtime PM reference.
> - The PHY could reach L0 while the data link stayed in initialization.
>   Patch 5 retains an early retrain request and issues it once if a
>   later downstream access finds initialization still pending.
> - The Rockchip PCIe client correctable-error interrupt fired at about
>   one million interrupts per second on CPU 0 and starved RCU. Patch 6
>   masks that controller-local notification. The standard AER service
>   remains on the root port's separate interrupt.
> 
> Validation used upstream commit 97d73c825122, these six patches, and
> Igor Velkov's separately posted probe and resume retry patch [1]. The
> combined source matches the audit branch [2]. The clean kernel
> completed 600 disable, re-enable, retrain, and rescan cycles with
> runtime PM set to auto. Each cycle found the FPGA without a driver
> rebind or a second userspace retrain request. The board stayed on the
> same boot, the client IRQ count remained zero, and the kernel logged
> no stall or SError. This test did not reproduce the asynchronous SError
> that Igor reported on Helios64 [3].
> 

This is design problem in many ARM SoCs with PCIe where the PCIe completion
timeouts end up causing AXI error and that's gets treated as either Synchronous
abort or SError. So there is no clean way to entirely avoid this issue in the
drivers. You can find many band-aids sprinkled throughout the controller
drivers, but all of them are racy, except R-Car Gen3 driver which handles it
gracefully due to the way config space access is done on that platform.

But the patches 1 and 6 do make sense on their own. So if you can send them
separately with relevant Fixes tag added to patch 6, I'll be happy to merge
them. Rest of the PCI patches are no-go.

- Mani



