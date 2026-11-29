Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C8E606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 13:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tGqwLOGu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YEHxdF5B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=; b=tGqwLOGuKojwZHufDPoSulMlXk
	cOAeP9cK5sXD17nTyhNIkaa2OvggLjW770NrgQpUCeZNDsiiM7JQSdy4R3qqDRL43X3t6/c/v6QJJ
	q5IpYl2sGY2OzETsb2BrgW9GnRka92Xdnj/NVynePZaJ9mMWbMWZhWGxzQPYNzo9pU7454g6yNeJx
	TTiE/nYVwGgcaW9oBXUzp8pBZKPSXetpwmFE3Qljbum0T01HFiCBw5sDZ271ypZX3KO0p4VsI4aU/
	xWfQoe4GwlmVvqNdqsEKrIZRpYJA0lhJIcU7DvvUTBprw+oAYPlclrqiyJKIcLMDjHb/7BKBq9hgc
	PeWUQyIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfPp-000000025gw-0CNt;
	Sun, 29 Nov 2026 13:58:05 +0000
Received: from mail-qk1-x748.google.com ([2607:f8b0:4864:20::748])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfPk-000000025fS-3yEz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 13:58:03 +0000
Received: by mail-qk1-x748.google.com with SMTP id af79cd13be357-948d83322f6so899488685a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795960678; x=1796565478; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=YEHxdF5BGiTL1jPTh5+jeRhQLH3eypWfDJXBaWHk3AY3B5w0nfRn1qOmQUjQshxhZZ
         v5QUlWFg8c6IhHSz11N7z9bEsOL0kXc3cIbNRnq9YLDRPNQyOpTRyqIeQxsNDEteKzT9
         Za6zXsa16xSEDohT6ZefVC43pByMocX5lVnXdKD3vy2Pkd1cwq9nXj1huA0sMBxAkei8
         8x6DU8LDdzpMPmJOL2lNGsVqLGf7WyFyiqnOopviwDd4ZkMCgumMJly6yOoh/3oJqWG0
         VKMXP0YhfMhASNGMmn1CcLSI4s3HUYoyqpxhDjOCF9xFiQh27FKC+gLZw73yu43H98lj
         PEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960678; x=1796565478;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=jXRRkkvK4ghvHsz2jugSaG5SNQFADT70CPA2P6bmHAEn4rjr19J/ovClnTVqaPEUAA
         TQ+Ldw1nfbDr7jpOGnzAvDjVSVjppYyMQzvLajyqWYHC2H6HMCK9Hzu/x24euTNWTEaD
         JPmi8UwH1345iJRK8vobfwcUJyXeFBgL7cQ9lFm+1ZDgyPO7B7yCDafU0AiC16OJ6daZ
         1gKaHPoA/4DumdFRRNnFrYTx8CIXw71v0ORsGmpi6mkBzE0JWKI4niTTE56qPpUFDyKu
         JWpdIwJCO2bOL5pzJiJ7a86Bdvbol59ZI1f5RdWpdlEnkR0yaLSgwjlwa4m8HJdZS+Vj
         rIZw==
X-Forwarded-Encrypted: i=1; AL+hErHR3wSPll4ZcwkZ108VKZfqAsKUZDuUMwOjHEJeFKirP5GCqVVge9Cafth1vdwPEJI9cifNc05w41Ev+9RMnsph@lists.infradead.org
X-Gm-Message-State: APuU4Z+zCVChv7YF8Y3H8WLqdW2bWpAeZ9elZ28lU0VWVMzzCrMRY0nx
	nheyzSOnrOQBOPtQ66PJS8K4+Ddl6mnd17v6djo+z8zUtjbt4Q8O9VN9onEViCEgtNV4WjJdnCR
	bOgT4kygYww==
X-Received: from qknre6.prod.google.com ([2002:a05:620a:8e06:b0:93f:18ba:bf7a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:838a:b0:949:7497:7c22
 with SMTP id af79cd13be357-949bab72ed0mr5110351985a.80.1795960678155; Sun, 29
 Nov 2026 05:57:58 -0800 (PST)
Date: Sun, 29 Nov 2026 08:57:56 -0500
In-Reply-To: <179549408701.90856.922626687148@iav.lv>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261123-b4-phylib-mac-pm-irq-v3-v8-4-e9f706e79614@iav.lv>
 <179548270110.3135.13757603939004535921@kernel.org> <179549408701.90856.922626687148@iav.lv>
Message-ID: <willemb.1480725d820b1@google.com>
Subject: Re: [PATCH net v8 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
From: willemb@google.com
To: Igor Velkov <iav@iav.lv>, netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com, 
	lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com, 
	niklas.soderlund@ragnatech.se, paul@pbarker.dev, 
	florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com, 
	shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_055801_019817_0D2996C8 
X-CRM114-Status: GOOD (  11.28  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Igor Velkov wrote:
> > Can phydev->interrupts reliably tell us that the PHY still has its
> > interrupt requested at this point?

> > Is this read of phydev->interrupts really serialized against the write  
> in
> > phy_free_interrupt()?

> Agreed on both: some resume callbacks set the bit again, and it shares
> a bitfield word. I will gate the rerun on a separate bool that only
> phy_request_interrupt() and phy_free_interrupt() write under
> irq_pm_lock, in the next version or in a follow-up, and update both
> irq_pm_lock comments with it.

Please go ahead and post v9 incorporating the phy_free_interrupt() matching  
fix and the separate bool under irq_pm_lock.

--

pw-bot: cr

