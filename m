Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95100606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 06:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oM1gHrLG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tc/o2IpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=; b=oM1gHrLGHXGzJXCxiSpfL8ldYD
	fDAS5ZYu99pqVlNTVDGMULqqe2oTz8BccUQbdeitD+312FzoU4YoMHp0sqB27viIwaZVmsIkAlwYj
	9HYy6Z5gp3zCgpcXIH4XInp+rClZ+hx7thqt1Cg+iGQ4ZRUcJbWOnXxWqIyqUB8XuIM/WdtY+oapx
	Y5cSybE7igpzawOUHVxIC/Bo0uw7EpxvhkLcZ3NNRWpAWBhR3vFElGzLDvglrFAdc1b20VyNF7L3P
	sFXuREqBy4JfrfBrDR6BEOIzJ8vnVSes/vzsWl6KZ1PWqphnkmvz/zOI8KyaNpu1/UbGRpngjHojN
	55w33N8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYkg-00000001dB8-1xeS;
	Sun, 29 Nov 2026 06:51:10 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYkd-00000001dAp-2RQr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 06:51:09 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3866a784546so13269969eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 22:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795935066; cv=none;
        d=google.com; s=arc-20260327;
        b=JvF3zZ2x0HQXweqwgz2/d4eq/XyFZum38ps9lCP4yxXM6aMOrto2vrEVNIz6BfM+Nr
         eb4MibO71xh2RV35mS3USeBrTcCj1R3JfJDAsoR2cB7x4DaCi+xh6mTN5mKaPSbNo4Sc
         Lu/CdOUn2fNQIAY7kwpHYXFNvMvGtK63LVcmpkDb9wEbzua+vn7f+1FWQHCK19rCnkLD
         QzKGOm4w7yDkBFev8arG9UIrEmVXyG9k2b4MOTGElyDwb68gX7X43VhMHwXfYehbLbjY
         y+R0xzMLTbfWdOjDcCSrs8rB015TXIs+XqJeB4iZM4RCwMK1HvA5TUXOivHEr5w3nIJB
         XB+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        fh=PEKK/8hGSRwHa3cLGwikBsMcsxQ8AH9BHcxVV4zK53Y=;
        b=eK3p8O5tXSiCV2PytoF/OYZD5DoBuA2z9SEpcgsHNuuvUM+wY90p7zfoNlhZEzNBoo
         87vSInM3isuYzf9NZoKiXAZO0l/wNulv+cbZk7jL43VsqII/cehPdZmvKfjjHGWtCa32
         YgVbsuPWxaxR1V8RC7TnAOZ7IDy1ZL9QloVPKFK1ZDTm9iBYyUBdqKQoctVSyu2Gz1RH
         aUIjlohyZ9GUS3kpxw4wWIaQsyHiNpTNo54qzkV3nhTqXh2a0I1sQW7kL6cLRCuajDoG
         omDXZZIidk9NfYbNKPuqHpvW0fx9OZE1j6MUTc5ohXRJj96XtswImFza0Xcjx1NJsm8f
         ODmw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935066; x=1796539866; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=tc/o2IpCrAxreQRO33ec7TDsrANoAHllUdPkHTWvabA8xfkfVmTRgCJyx+GqHt8zM8
         DQWqoQrNji8QAEG3LiiL3DownPrjKhQgF3hSU/b3HBheyRtMU67bT+O52cRsi74Ax+La
         prjNTOA0pVZOqH+3O1T1zYCk0tpM9nCK1TdxtUUY4ujsMQuX0sthRC880gIJCE/i6L3A
         VY8CSbr+9dr7Nmt6rO4DZIbfJSWQbf/KhLO9czYh7THzlOKD8/ZmTheBPx6RZSfPQA4+
         3gBY3PACyKqRHNHhSaS6VKeesJfnZ2kxdm7pHuwUnrQ5/+04+3ezsltSXkKOS6/OIBgk
         4dcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935066; x=1796539866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=GsP4w/4wWuNng0up+k/kt5jWGkbJyIacDgYPbVMwhP8Lik8s8//EOqmT1o95Cjvv6S
         erQF4vRf5/L4drM9zf/64m2F/HZuIOh058YikL6QkXAMnlLn73Ks5qWGMA/Y6xExv3AL
         LkpTpZi7Nce8lp4yxvzZrOib3G2bIF2xRskK4x0slB2yL8k/7UiPX+MTWQ8yprI3uXpz
         5TKlrq1Z9m95Ahj4zpldzS/yufjFP9pX4NMwRPlBfvZxh83OORxePRdAtjv/zX/Ld6KC
         aLmYQfXnV3ZCRvz3CQvi2qvbOorlu7/PwtINKtc3UVbBQPwXPDzxMhzKL3zR5wsQsGOW
         516g==
X-Forwarded-Encrypted: i=1; AL+hErFGqZWTj7KVeJrBxoMq2Gp1jonB4N5oNrVj1a6Ga+/vzOoQTxBsMHoz9iTQxTAymnEV6stX/1jgEjJJeYN+gCoe@lists.infradead.org
X-Gm-Message-State: APuU4Z9wiXcpcg7MdI5voMpVnmEFK5NU7QJMbfel9JiDJCy1ow/RbGqJ
	gblvb9r+aYst/kdgK1X+0+ZlEnuX6DvNQ+ZSYt4BevAX8EPsL1P97tYEEJNgWG+Ok/OFTgl/nl3
	UiPYckONO8Qj5TkFI+wTTK3daA0zWv70=
X-Gm-Gg: AZFdTZdCRXZkzWMEqq1mIZZOankOhtlQawNwCxq/KIoct8h/nhVHKOK+HLg2Hdlpkxh
	9dZjmJ6HFj91lE9hyd44xDinxPf4G4CI90TgCTbiN4nnPbzmEXTFFyQhwj+7pW3PuqKq7q5+HOu
	1TwhoCNGIqvPPM3Kdm4v1KDTOhnrNeO5hkHGq2HYN7IWUCFtAXqUMVRHyke0Rotua5LEprpGtZT
	K7BtsZAOCPrUEFcr0fEO2zNAD7denAa5UzRz11d4HbA/JxXyOOWafjPMXMUUx4xteYlPiv+oYbr
	VqpKpA5jMGF/qoz1UCOFO1gWzolLZsL+KjUj/ead2M3wMUmm4rUDN49g527Q2Tz76u7V1g0xrr9
	r/02Av5Awc2V5lkWzkAYxUBHUO2iINGxTczV+
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id
 5a478bee46e88-3869a150409mr26456734eec.33.1795935066509; Sat, 28 Nov 2026
 22:51:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125072124.2997511-1-prasanth.r@lineo.co.jp> <8497d7101dc7524be91edbaa5a9face5@gmail.com>
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
From: Prasanth Ramesh <ragaprasanth@gmail.com>
Date: Sun, 29 Nov 2026 15:50:34 +0900
X-Gm-Features: Aa3M54q2FQJNN3q_psb_b3Q0MQlfvUpxHd3osF-qzEHeIEqR2QLsibhmNAFeyVY
Message-ID: <CAG7eodFoS8bihNBXPLJZKsbNiDNiho8OjWV2hciwVAB5UTOdZw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Input: clear the wake IRQ on unbind
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Support Opensource <support.opensource@diasemi.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_225107_648757_F2863D5F 
X-CRM114-Status: UNSURE (   6.64  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry,

Thanks for the suggestion.
Patch https://lore.kernel.org/all/20261128232509.3175087-1-ragaprasanth@gmail.com/

It checks dev->driver when the wake IRQ is attached, as you suggested,
so the PCI WAKE# IRQ is kept. With it, snvs_pwrkey and rtc-snvs rebind
on my Sabre-SD without driver changes.

Thanks,
Prasanth

