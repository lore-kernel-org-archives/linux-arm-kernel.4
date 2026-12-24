Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2B7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qGxsRo3Q;
	dkim=pass (2048-bit key) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=D+pA/q52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KBxQIDk8P+9mJ86jRWteQDInLwh3OpHP/L+PMeJKxcQ=; b=qGxsRo3QQmMX+yqKDespZE75XP
	Noxrf2P9BUc716eikUU3t7kAX0u+iWVYb6T3IMDt5zVKI2lCE9URfIsjf7Hf7baOuOp/il+ViTK99
	vnZhZTbewcUm0WeCPqLgqKLCrIeHfqsGN87Mpdwt3UIwCLCQWEGXXEVtOOl7oeM5YqYKPEE1IMkvD
	YLN1fRpod1IlVWBj2jLB3iSZaxSZiy5qAYHNdfzzbMi8j52cvR1itHq8bYR231UgBPVtJ1He2Yg9F
	nvEnszLsUmStm/yrBK4+dJjiGXKYr0b5wI3FoaP8VILG8VsCz+EkNyWVvCJPB0d9qQY0mFt3xmr2T
	Z/mztQVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnE7-0000000Fadg-2KDy;
	Thu, 24 Dec 2026 18:07:43 +0000
Received: from mx1.wiredblade.com ([162.216.242.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnE5-0000000FadB-28kV;
	Thu, 24 Dec 2026 18:07:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=KBxQIDk8P+9mJ86jRWteQDInLwh3OpHP/L+PMeJKxcQ=;
	b=D+pA/q52tsmJTakVJKQqlX5hEojXMuShdCUJgja8jqR9kO6a3YowBWHe7Kb7RL/WXjavHvBApk8We1sc0ZcLpJm9zAPM3vx58cer8RZ7h1Gt/tS1Wos4z5esXOSqnUyoaYrO2kNBgDAh9qA5xa5rff4sZjr22e5tFYZ25xf97FekLc3J8MB1lkO/QALVV+XKrWqnMmgC0UAjN7wur0YX5F1ApIDHNEix1hxaRISnsLuB9OGhTCY2ht1Svr
	rHAu2IcFcXd8KikZ2tQpxxLoFfllcCs081osy1ZeFw/gyvzPRlbz87+5vG+VoSbloqSrLDk/bXGTKjze2blO6JnzY7Xw==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=dxs+X3GoObNqqxIAPKKlcKtXHsTLF/4lBjwT3+WH94tlkW1+b7dY1FbVIu9R07CyEg1Ec9tHqsXtYtQdWC3Sh3qguXkqJoJBhafz2SGNOi0PJzvKBsy2ec9RVbaagBeTFzJryMW3Ca/6K4DtDbaHSVnVVx+CJYAOKcc8E8lgYuAjcOCTS0ujbiHytHKVYd4XNmwszg1qvBA7w6PIffYsxpz6rBgpK+rhPACKyFtqhNQxJEo2RMuNMXgjq4
	9etN4nNRRWKKl84lRFPEzCaF9fLLfFsXghQhHVD2Sx5Jwsu/1XULbfINJOegP3m4PF1qF/OcPvTBugFtAYBaQETdPVAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=KBxQIDk8P+9mJ86jRWteQDInLwh3OpHP/L+PMeJKxcQ=;
	b=iGLJ+5zlYSGPUawNp+RuQA2nfPDXhjeV9UIoXJVxgC5BzNzUOoAGtr8Bx/jICIRYeI2Fy3BYWZLCACLkSgYIaLN+iCDH7R1XefmtCWO+ll+vRWLH/VDbjPCCKWO1tSBRJpy5UQN/qg3VJ1lFeqiSOwfO1IVDUlo3nEROzJpotfzN5hBN0yhFdIZAkfQ504qfYK3jWaPtPnRJ6dFhUAq3/nqWtigTVqgU2ahD/UE/P5jgmMp3YSDms1y1Me
	oqXONc9LAC50TSEmU5cZCih5D0XeSWhCX9U+h4LuPpSP0Qr4C01MQ7wB4EAmXZZ1j0dTeQzolqCbvGSkvXwaGPEys9LQ==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 18:07:29 +0000
Date: Thu, 24 Dec 2026 20:07:25 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Coia Prant <coiaprant@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay1fXW46XXIouzGT@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT>
 <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
 <ay1cwSvy4QuLQ1nA@GRAPHRT>
 <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_100741_590427_6FF41371 
X-CRM114-Status: GOOD (  22.49  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-25 02.00.23 ++0800, Coia Prant wrote:
> Marius Dinu <marius@psihoexpert.ro> 于2026年12月25日周五 01:56写道：
> >
> > > Thanks for testing on RK3288.
> > >
> > > Agreed that RK3288 shouldn't build a driver it can never use. But for this
> > > regression fix I'd like to keep the change minimal: just drop the select,
> > > so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.
> > >
> > > The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
> > > select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is a
> > > separate net-next patch rather than something to fold into the fix.
> > >
> > > - Coia
> >
> > RK3288 (and armv7 in general) is practically abandoned. If you don't do it
> > now, it will remain like this forever. I hope you reconsider.
> > Thank you.
> >
> > Marius
> 
> I hear you, and I don't want this to sit forever either. But net only takes
> fixes, so this patch has to stay minimal: it just drops the select and
> stops pulling PM_GENERIC_DOMAINS into RK3288 configs. The "don't build
> PCS_XPCS_ROCKCHIP on 32-bit Rockchip" cleanup — conditional select in
> DWMAC_ROCKCHIP plus an xpcs_rk_create() stub — is not a regression fix and
> belongs in net-next.
> 
> I'm not pushing that to "someday", though. I'll send the net-next patch as
> soon as this fix is picked up, with you Cc'd, doing exactly what you're
> asking for: keep PCS_XPCS_ROCKCHIP off RK3288 (e.g. restrict it to
> ARM64 || COMPILE_TEST, or gate the select in DWMAC_ROCKCHIP) and add the
> stub so DWMAC still builds.
> 
> Also note Heiko's point that the real RK3288 breakage is ROCKCHIP_PM_DOMAINS
> depending on HAVE_ARM_SMCCC_DISCOVERY; if that becomes
> "depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64", RK3288 gets its genpd
> provider back and the picture changes. Either way, the "don't build an
> RK356x-only driver on RK3288" cleanup is worth doing and I'll do it as the
> immediate net-next follow-up.
> 
> If you're willing to test that version on your Tinkerboard, that would help
> a lot.
> 
> - Coia

OK, I look forward to it.

Marius


