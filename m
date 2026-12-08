Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4867606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mlh5clMo;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=; b=Mlh5clMo8r+CHe
	M97hzTDdKw83eisDXMcvoTm5uf5+FI/f1vqKEz74PWeu8EEpo+RTSKHru/Zi2D5h/FxdqkfBmGjW+
	22QQgrDZQeCpNF5z49CA0xAo/Ryf1x0d8FSz6luuAq+qniJWp9ggoHHFRvsKOuY7Rw2in3bM62bEP
	k2Plnlnwdo06bNiFIR3igcVscb18sMpnTGTjyoJLexVHr8aWfTCtf0b8VMpsaaM4EwrIKdTKLOpfy
	wfn5ykHC76SJ8USXwXZgqIf9Q5dSlb5Roc8TsYpke7Mz5my73Vm1RvnHSLn0o/PCkTURtoc4SUsZN
	j6ggonskvqK/rTxhE52A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSQ-00000008lLe-1i1w;
	Tue, 08 Dec 2026 10:30:02 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSN-00000008lKG-2IKv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:30:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EC39E1A196E;
	Tue,  8 Dec 2026 10:29:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BDF3960259;
	Tue,  8 Dec 2026 10:29:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2AE511EA0C52;
	Tue, 08 Dec 2026 11:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=CAIHMZ7Il/mJA5kG1/t140mCLK1qENK7PaoeYd9/5x5gt+ku1homgWUNAhd/pUcgappjRT
	MVjotSv9TUDlVK8BN5UVPE7/bs8zWetFNfqm+fxFMUWlxIj/utbfasc/I2Cb6+xp7+u+CR
	u5bHcf36rw/r38tlDHoCd4lrYq2qwNO2ntJtymoUYkT0LRZtGYQTRWwqCMn4skhM3MgEHS
	5CFXggXDLPmh2hz4e5dicgruWKZ9RUM7a8dpafxSmkV/d//eX3CRL1/gSsO8W2ULkDH6be
	HKpi4bBaqHb+nyd6Hil2Tod1ba0tuUuk/j2dWW8HDFH/UwBT6pj9/KymYNboOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:53 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:29:45 +0100
Message-ID: <87se086p5y.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022959_722024_599A8FD6 
X-CRM114-Status: UNSURE (   9.30  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:

> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Ingenic,
> Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> grouped by driver.  The fixes cover ECC register offsets, return codes,
> and buffer bounds, raw read and bad-block error handling, command
> descriptor validation, DMA completion and unmap paths, and per-chip
> subpage buffer allocation.

Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
(at least), there is a bit of rework required on the others so I'll let
you set up a v2 for that.

Thanks,
Miqu=C3=A8l

