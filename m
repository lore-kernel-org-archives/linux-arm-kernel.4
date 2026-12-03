Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F29606A6AC
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CXfc6B2e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgfEiYCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=; b=CXfc6B2eIsOFal
	H5chC6Pa2Fey9L8Md6i1QfSwnmYivniY+ZCtn34PhrS6BaH+d0qyEVJ7cNNdHDhE0dOnkLfQm99T/
	pB+sfT8Al+AYyt+OGCUhVLDyom0j5lG/fCmHC34//4hNjD2j7MzyOszNqXukkTbte2+QZOCQSxydX
	rS7Pzza72YEet0RVxh6boBPIdzHQERq+b8JA9Wdg2tQD6MDIpZtvUZy/SF8aupx6XJ6cRfAF0l/Xy
	nbO4xaXgy6ZrHenrIAn3TWMaCUznPKuBpBZcjDEYDBNRvwKo7Z+ETGzN+3Xkb4xv/yeooVux47vG9
	hIFyS4CPPtQcnSrQta9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2v7-0000000DxiZ-3jJS;
	Thu, 03 Dec 2026 09:16:05 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2ur-0000000Dxfj-1vfh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:15:54 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so73513785e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 01:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289347; x=1796894147; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=TgfEiYCjVtJIDBVsOX0shCSxhJRxmwaGSJdhSIXb1zpP/j5rihG7clmnE7l0TFCXta
         vaXcMym7vA70oWYir7yTY2a1+42WGXXstJzqvU9mWsWpkyPTWGPjx3eKhHffi9o62gZC
         KG8aGs8TMTMhVCofVMNveF4M/BqpsMtW+YJVDwtFDN08bTJvWBldQnUbl/HUhEY0uxb6
         foXHBL07HopmiYP9DVQHFHIR+mUYyp6SBK9CpT0T+podF14Ji/WniXfi6VwI81ilsYYz
         GBo9Ij7B1Ykbm03O1yVd0xNhy2l+M3h0CCLuAOHgA7oCUSHeNqg1nfxLNTLTW1RE7ip+
         J3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289347; x=1796894147;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=soPbXsQLjxoop+PtAr1NBCim9c+ovKhHIqyIt7DbdTfEBzptI8KEfO2sseQz8xFPMv
         ah7NzDb8Q6c9aV65t7XS3zkj+G/6glVKCIzSFtB6rlwseGtEAz3YTHWEDr61vCQHVANM
         J7ZBuhwg/mcJgPYjFON4guVFT42rNfHrPdV/0fdnX1JdORlO15AYhnW65Tls4PNGQQ/e
         uSpEiOwGnsUM7VXNFGHIKUM2xTllM1RAYvLLc1lnI0VR6DK+1S2ampXaQP55M8Pu4uXB
         PBF/cjvDGKuVaTpjLgHih5FTNC87qfaq1WtqkE5M/FCYUs6zQwuqnn1IEfiN4fNVGpJh
         myTQ==
X-Forwarded-Encrypted: i=1; AL+hErENEnfvCiAR8o4tcryowUl2DOu7O8mG1wrqNDMSfLUvjuVIg080gPr1020QO3wJg0YB4tzCDtMc8TY2ddtJkYG2@lists.infradead.org
X-Gm-Message-State: APuU4Z8+d3bIAKk/35F5poDoIwaHK25crSfoetHG79SCRBFTg05crTcJ
	MIZMQ22rAUwYJUijjipTWJgkndjM3C6tLRR5juFTXBFHh3eTxkLDqpaF
X-Gm-Gg: AZFdTZeRHT14Rljobh8B4rzFKbQk5M7RoWZpKwZAyCu/TyCKBD+rDOGPK03Igq5ESLS
	uaovRghnQMqcWztvI5mwH8ujXw4Xvq49ejgHV+Db8q96bT2zc9wNknsr2df6VDqm1/P6ZPDsr2e
	W8K/HCVe4BdvubvZqFVvYDe6+5MMIQr9bbtOKXkcaTGDdWMQjke84resxUtNQxqDIT3lkrd8IxV
	FKh3AmMCgCElPdTt1ODew4Knq2SzfTIJCDcXFBiYb/1BQ7sXwnMNdMkSFqI/GvExGa53uCytNtf
	tm5KYPH//6eoxP0kqfc7ynimPnBeRlnqGvJO9nmKmdqERTrsexngo2k07bKxY4faGSPUcPa4bBh
	6N3y+GDTU3seYRHH8NgSiYbfIaDeroXgah0Gua8dngZz0MDTtjSG/b9ze6jX4NOuPfhSswsiZui
	X8Wmtyq6k7jMMsuZAzufKpouYV3u2ekUIrnKLr9mjizkCeHWp0xT9JYlOs8AOw4ZQga9HXHrNV1
	+unzU/7cCVOpsNzYFlWcvGnX+NfjXpYJtpYX4VawbLoK24sgMkRSMH/L5fbISKbJ+Upiq+HpAEN
	ZNJ0echPKPLREZ7vEpbcir0UEUrmpzMcniIi3vIQ6HZnDkFsMXsUO9gdHNTprqXJ
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr829517555e9.22.1796289347352;
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm115688155e9.4.2026.12.03.01.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Date: Thu, 3 Dec 2026 09:15:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261203091546.00a01892@pumpkin>
In-Reply-To: <20261203073646.3099665-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
	<20261202224025.07df2dd1@pumpkin>
	<20261203073646.3099665-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_011549_536934_C973D19F 
X-CRM114-Status: GOOD (  19.66  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 08:36:45 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> Hi David,
> 
> On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> > Exactly when does the truncation happen?
> > That is what actual values cause a truncation?  
> 
> None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
> n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
> do_div() gives the exact result today.
> 
> > And if there is one, why does it only happen on 64bit.  
> 
> Only in the sense that the divisor is an unsigned long: on 64-bit it is
> 64 bits wide and do_div() takes a u32, so the conversion could in
> theory drop high bits; on 32-bit unsigned long is already 32 bits, so
> there is nothing to drop. With the real factor ranges it never happens
> on either.
> 
> So "on 64-bit it would be truncated" overstates it, sorry for the
> misleading wording and for the Fixes: tag: there is no bug to fix. The
> patch only quiets the coccinelle do_div() check the robot reported,
> with no functional change. If the maintainers want it, I will send a v2
> whose commit message says just that, without the Fixes: tag; otherwise
> it can simply be dropped.

Coccinelle just needs ignoring (again).
Type based bound checking ends up requiring something that supports
indefinite length numbers.

David

> 
> Thanks,
> Romain


