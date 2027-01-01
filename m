Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ADE606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 14:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=StMdwTaq;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=InDrC9j3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BhClU3mre/QbtvNZpcpd+SeTuWnVIRm4vI2UpZmgGNM=; b=StMdwTaqKwEbNXcm5NUad9YgTY
	PCojYet4Qd1B25zbF/W80JDllrZ+yY41enie5cplYC62VnIAH4iG4pZumRBBCxsMpLDuKBWPxe7V5
	zFm4PM/sE2oT63VOH2N5Cd4gqVf7FBKdLd3u9y/yzDfG1xrBrA/sQaie2fvEatn8VdOJRKDrUL4gO
	+zOJJ+DO37w1Hehav9Gfkq0BPE+CbnOaFhJUyOQRgEdtpTLbErcDNRADrZKUbywXGF/gLELBwRNxc
	+Sja/hyotb05+DP+owmMI0nGd0Ui3wsaaggYkpZUUjhZj1YxXkG5y5WMADphHC7s8hiPU3H8v+1Xt
	hENNY1jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdgl-00000001ZEQ-46iM;
	Fri, 01 Jan 2027 14:33:03 +0000
Received: from azure-sdnproxy.icoremail.net ([4.193.249.245])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjdgh-00000001ZE3-0njM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 14:33:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=BhClU3mre/QbtvNZpcpd+
	SeTuWnVIRm4vI2UpZmgGNM=; b=InDrC9j3AmUt4RpPpff8ydRj1NosrPRMCAgRi
	NI1KAlCqHM/WamSx/1TWJhOHfPZpwLi9hAdqmlzu/a6jW0tqiegbyvMTqcLn5Q9j
	EYiBFR9ThH1clkWBdiyuwfNq8sMRt0HxSYbyD4HNYY0HwCgwq1nfFAazEhfnsfyj
	nkFTKM=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAnGSEUuTdrIcvLAA--.24724S2;
	Fri, 01 Jan 2027 22:32:52 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.181.6.113])
	by mtasvr (Coremail) with SMTP id _____wDHAN0SuTdrZcwuAQ--.48187S2;
	Fri, 01 Jan 2027 22:32:52 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: ti: icss-iep: avoid deadlock when cancelling
 cap_cmp work
Date: Fri, 01 Jan 2027 22:32:45 +0800
Message-ID: <179881396505.30927.3971597717022347432@whu.edu.cn>
In-Reply-To: <179879478467.8468.10726831305038035773@whu.edu.cn>
References: <179879478467.8468.10726831305038035773@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgAnGSEUuTdrIcvLAA--.24724S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJryrWw1rGw4xCryktF1UZFb_yoW8Xr18pF
	WfJ34Yv397trW8KFZIqa18WFyrJrW8tr47GrW8Gw18Wa17CFyjgr4S93Z09Fn0vr1kJF42
	v3Zaq3y5GF18ZF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jWeHgUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUTCGs2djYYYgAEs-
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_063259_955035_E197C985 
X-CRM114-Status: UNSURE (   5.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Willem, Richard,

While double-checking after posting v2, I noticed a gap in my assumption
about ptp->pincfg_mux: unlike drivers/ptp/ptp_chardev.c, the sysfs
handlers in drivers/ptp/ptp_sysfs.c (extts_enable_store(),
period_store(), and pps_enable_store()) invoke ops->enable() without
holding ptp->pincfg_mux.

Because v2 releases iep->ptp_clk_mutex before calling synchronize_irq()
and cancel_work_sync(&iep->work), a concurrent sysfs enable can race with
a disable:

  1. Disable clears iep->pps_enabled (or iep->perout_enabled), drops
     iep->ptp_clk_mutex, and pauses before cancel_work_sync(&iep->work).
  2. A concurrent sysfs pps_enable_store("1") or period_store() re-arms
     CMP1 and sets the flag back to true.
  3. The first thread runs cancel_work_sync(&iep->work), cancelling the
     newly queued work item so icss_iep_cap_cmp_work() never advances
     ICSS_IEP_CMP1_REG0/REG1 and future compare updates stall.

A concurrent sysfs disable can also see the flag already cleared and
return early while &iep->work is still executing. The v2 commit message
therefore overstates ptp->pincfg_mux coverage.

Before I respin v3 (after the 24-hour window), would you prefer:
  1) Restoring iep->enable_lock in icss_iep.c so the fix stays
     self-contained for net/stable, or
  2) Acquiring ptp->pincfg_mux in ptp_sysfs.c (separately or together
     with the driver fix)?

Best regards,
Keqin Zhang


