Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CE7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CXqUw6hw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaC/I39Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=; b=CXqUw6hwrpxiEIw0c8uq03ZcG1
	4QrYtnM+U9NEJ1UH1cD9jDGRJSElKmafYqohI8GldQVMiEJ5A0kGTVujb3AfwjOzgTb4XavutL7vr
	6g6DlVax++Q4GS/CtKQgbSf7Us/FG0Qo8bxAWb9oH62LaEXR5/Gjk442I87L2fYnulagTinvJDUfi
	gEmGOBRjf7Mw2ULW0I3W+lTynCgteEftewK7uGiCeEMi+ANEnIw267wzxsjrPigxb2lWvq7fKET/n
	pPOLWT9wm44SKuV4f67w3XJp24p6todOPE4hKWXDrKnTge4JJS5FpA9DcpXWLiDw6w2d5227yTh18
	aEI9+dTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvzN-000000004Aj-0HwA;
	Fri, 11 Dec 2026 08:28:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvzL-000000004Ad-3Nvi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:28:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 351BE445CD;
	Fri, 11 Dec 2026 08:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69DC1F0092B;
	Fri, 11 Dec 2026 08:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977703;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaC/I39Y1025s/i+xapws3KnO+nFgwMaRWJNU9jLzQFGXB5L/8g1D1N6NmcMpUmIm
	 oM+4cGcg7g+TqymM5vLexKsAETSXlFS+UR7lDdu9ugoZ+FWy/zggaHo8t6DAH0/M3o
	 BfnrBCtAyEZHealhpH6hUGnMSx2dSSQ/St2QYtjYHaLUcuE6upQv0m8AB2qc87Yd48
	 NB5ovYi3xqN5R6FTkdr8Rklcho5rB1oingiLPkFPDxSyMLbhlebeZ1i028e0be5++W
	 FazJx340nYheQuUT0a9MbiE/a3hRmGznP8TUCpvZ65lt4S3zbwdxVTLjY7SYnn3ra3
	 NN/Et3nr8zhlQ==
From: netdev-bot+sinfo@kernel.org
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Suraj Jaiswal <quic_jsuraj@quicinc.com>,
 Serge Semin <fancer.lancer@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Russell King <linux@armlinux.org.uk>, Bartosz Golaszewski <brgl@kernel.org>,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 Andrew Lunn <andrew@lunn.ch>, Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Fri, 11 Dec 2026 08:28:21 +0000
Message-ID: <179697770123.3307.10182967903138075081@kernel.org>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

