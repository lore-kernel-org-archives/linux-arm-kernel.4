Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C06606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yanS/AAd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbZV/Ucn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W4lt/XjSVsXnPJQ8T/Tz8fsLJGclOmqHpsYu5cjYWQo=; b=yanS/AAdCZuxrf
	DV1Fw9immgmixNWAZGL5G6pxS9Pxr7fbRuUYAsYodjLgMGYxxnfGnqHf0K0Nsy2gciBystCEBMbTq
	F0HvjNOSw5BLhrfIZYyz38iROYppDKhiG+9swgPAq+esWEki8NeD3E0JkabhzOOjqW201DW+jwi2I
	0D6Ud96n5/ar0eV9XFNFWTwDYiuwyORNKoFu6XzWuflchkVt5tiSa2B7BvPX0hOeJy9abwOONmQdn
	m/gW+na0r5KfAM1w8AcrxPxE/A/Xj0Kzaybt0zzOmGSb5IGc0l6X4AFbN4t1cEWhNXLG2aOxdRCKw
	42wgrFauRAU6kTKWpVtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJz1-00000002oTV-24Hc;
	Sat, 12 Dec 2026 10:05:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJy5-00000002oMY-1MJu
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:04:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80E81618EC;
	Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FAF31F00936;
	Sat, 12 Dec 2026 10:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069880;
	bh=W4lt/XjSVsXnPJQ8T/Tz8fsLJGclOmqHpsYu5cjYWQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbZV/Ucn5e4Ej0MIu/j5zgPoAye6UntyiIOgHVnSleFyYpcddHBCzEJMh2j1y+C+1
	 YfmMjmsM02bfcke7Og6js2GBDvAAFOqaH5iSFuXDfAHawz3SO1wgUJ9h14u+hzS5Xc
	 h6dqrwcjcy7O7+CwBXH3pxefgVDk9CDdyv4rwROJ8gej698nb/R05qIsMpHB4VNQqv
	 4vGbEXTQnCcWAKfSbGKAm1cn4PJ8VCQw1UFQJttl3QM4RVL9vLWomWsSy0NwWrkE0w
	 lkFOCI1V57xKRtYX9VkIUU8sNCBQRZ6d2xfmGmGKGQ+7EwBJMhchtLnOe9htfCSUpb
	 xLwXElU2x4WeA==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: qiang.zhao@nxp.com,
	leoyang.li@nxp.com,
	linux@rasmusvillemoes.dk,
	timur@kernel.org,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: qe: Disable manual unbind of the interrupt controller
Date: Sat, 12 Dec 2026 11:04:09 +0100
Message-ID: <179706983797.3104288.5277603167105914246.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=617; i=chleroy@kernel.org; h=from:subject:message-id; bh=JtAU30VVDtFNbnSRWDTL2OXdes0oU1I0R4KTqOz6v/U=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqjbbb+37k63l7/Bgk75N0eXXytc/Xml+2pG9zQ9N W35NYqbOkpZGMS4GGTFFFmO/+feNaPrS2r+1F36MHNYmUCGMHBxCsBE3j9k+O/0NEHjxM3PqVnv 7wX+d+f5djeE47npiqBnJZNjU454bpzPyHC97tzkguIzt1+e22Xc8d010vryVg6Fo3e+O+3Z65j 3PZkFAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 00:29:03 +0800, Guangshuo Li wrote:
> The built-in QUICC Engine interrupt controller leaves its cascaded
> handlers and interrupt domain active when manually unbound. Suppress the
> sysfs bind and unbind attributes so that they cannot outlive the
> controller they dispatch through.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qe: Disable manual unbind of the interrupt controller
      commit: 226776980cdb006676cb367e0efe6ce6598cd15e

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

