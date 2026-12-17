Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4BB606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RNxxl2vG;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d39+NjLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xWo6JkRR8+ua3dnaTCj/1B+Yy0T5kL0IoXnAGRMDWYE=; b=RNxxl2vGpboYae
	DaE5I70vuYuwP6WJuOX9npNAhtfNmxwxgLT2enUDEfd5tsT1cRbLaeoBm9If3br6KMfvT+PQQnuJX
	L/uYsr8vEk9INIL4sjbZZMSqh4Pa8CViMs47rYXLow3+7LSM2qJFtyL/COr9DfViI31oqTusoOhuj
	myFE9Z0FdTh68tKOyjN7sSQcrkg404wH9N27seC1ggiwd8XuP9auQcbXrMeTRl0/e+OaN9WxtQEoM
	CpEy+VBS3oJ2hQbApOGnb6GhzOu2hN3wd+n8BCJB52gDCtDJC97Yrzkg0mfldyKrrNEMhKIi9wz1W
	WXZl5QS0tfRgfy0XFewA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cJ-0000000GYNV-46e7;
	Thu, 17 Dec 2026 11:25:48 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cH-0000000GYMg-0E4x
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:25:46 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5893D4E4198B;
	Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21EEE604ED;
	Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 86EBC103C0B34;
	Thu, 17 Dec 2026 12:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506737; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xWo6JkRR8+ua3dnaTCj/1B+Yy0T5kL0IoXnAGRMDWYE=;
	b=d39+NjLr6CSxMjRjVdX2BEQUdXSu91+/7sDH42wvoB8rKYROCF9C4SVK9PJOMG0pFbNEL+
	h5i4eQorE9ujjAdP32YEve+Tz0Z8zmzaB25HdFikheYGnAfakOU588834sAyGUrWtacnDG
	UBRzPJ+NuIo7pMQYWugXvXZpQNXOD4Zrdfjg2AoRCigtTYi2lKyjZMUgVZ5KE0RiDT/p9L
	xEdV36Ess124EKzsSeklbm3G2kxcQCa3rQrE5i/MQ8MGk3TxvOCLRyGifCHdw/deNMVDyS
	ybNj80NXZTPVTBKGWtkXZ3enxYjzwcGH8iv1fL8aC6mcRzqfxOR+EH7GZxC/Dw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 linux-arm-kernel@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abhishek Sahu <absahu@codeaurora.org>, 
 Andy Gross <agross@codeaurora.org>, Archit Taneja <architt@codeaurora.org>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>, 
 Bastian Hecht <hechtb@googlemail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, Gabor Juhos <j4g8y7@gmail.com>, 
 Guennadi Liakhovetski <g.liakhovetski@gmx.de>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Hui-Ping Chen <hpchen0nvt@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-mtd@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Md Sadre Alam <quic_mdalam@quicinc.com>, 
 Paul Cercueil <paul@crapouillou.net>, Richard Weinberger <richard@nod.at>, 
 Stephen Boyd <sboyd@codeaurora.org>, 
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vipin Kumar <vipin.kumar@st.com>
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
Subject: Re: [PATCH v2 00/10] mtd: nand: Fix Critical and High issues
 reported by Sashiko
Message-Id: <179750673033.120437.2727359542153670614.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032545_237706_A1E07E7E 
X-CRM114-Status: UNSURE (   9.11  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 12:03:24 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten Critical and High severity reports across the
> MTD raw NAND and QPIC drivers, rebased onto mtd/nand/next.  The fixes
> cover Ingenic BCH register offset and ECC error-correction bounds,
> Qualcomm NAND raw codeword length, bad-block error propagation, and BAM
> DMA descriptor lifecycle, Renesas SH FLCTL DMA completion and unmap
> handling, FSMC dead DMA removal, and Nuvoton MA35 controller subpage
> buffer sizing.
> 
> [...]

Applied to nand/next, thanks!

[01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
        commit: 9255803f06a7a3f7d2a7b9f5893f8f7b2728957d
[02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
        commit: 7b1952f2729597268ccdc298d0460156a949887b
[03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
        commit: 184cd7ae45c681a3b5038e23b481ae9aeb631a6d
[04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
        commit: 7b7ca7f8ac3d948f537174f2e0e44a6d9c197a16
[05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
        commit: b153952dff8d5828e27f5037028f16a357f415d1
[06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
        commit: 0a34028388d78efb63fbdec19936f1a8dc498d6d
[07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
        commit: 92f22a448fd6c9a9ce784f08e4420baaac8428ee
[08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
        commit: 900c4944f5c3cd1a06056718fc0e586562e74b7f
[09/10] mtd: rawnand: fsmc: Remove unreachable DMA support
        commit: 3cbdf687b1f89f68c63685b09af2815e439afe23
[10/10] mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
        (no commit info)

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


