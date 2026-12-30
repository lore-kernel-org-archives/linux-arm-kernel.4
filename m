Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DB606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oy/Wci5U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnvg4JU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=; b=Oy/Wci5Udg+q9M/6HhKrgTOjqY
	fRAUezXzHXjWvWx/IQj26d3wzAM5pvRzTz+DMPiyA4MlDRw5zp5mGwvV4IPoOooSO5VE1wIoGecbP
	AxBf+N8X/+Sdq+YRSeRXaDwFRCFWi+/7efBC/brksVvuhcBhVZX7d8pPkiSlVZCmy/B+7sfDU4xAR
	575yzz2ONdS9Q/ri8B878hzDdSL7gc/FqjPZ/O/RgMReENCtjPuuvLzDILjA6UyLCoFqQhAbeLMcq
	2tEFX5HfxxStyk5xVbPMI6rzRNMbJM7Ug0UUJjgqfRJ0JyL1aw6dIxkJf4eAxtjcmyansSqovLTWP
	2tZR0Tig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqBA-00000005MG0-0Ujy;
	Wed, 30 Dec 2026 09:41:08 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqB7-00000005MFI-2Xvm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:41:07 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso5406535a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:41:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798623663; cv=none;
        d=google.com; s=arc-20260327;
        b=pn2+XEM2jM/86Y6WOh4RIhF2S5RS5QSxIX38+/CIxZIEaI7DmwwzxF+VULQMXW6XPV
         at6p+DjBVrBRxbwfm5dgnDpJEnZJNRAJYndORD6wDwJ32KuXDDw2sf+IIpJhxq5zz4ia
         BMM7Tj/ZbevVGc+6k8OVuzubJb6/tC45qXm70zmUU7EHlwfMxMtwzgP8yUmkFvx8Bae7
         ft4srJ2i+vzBtrfjOjkIejW4wqpNnTN/MuQCGKhzyJbXUk0V2k85ul8CGazrD2yhYCBy
         iS2yD2bzAesKwcVyE6pY8Aa1RRLK/lfse8Mf+lsJFEVkuKCeGvdftKOeEbPOAvp9SFJ0
         GXQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        fh=kUOVd0/pEuyRMNQEgnoRrciBsuVwv4fXxtSE1Olxl8g=;
        b=H1aha4Pep8V1p9REwB8yY0qlx+a3SG7cR41ntTwvAr3qGcEjdr2O2dUkadETcmlpGo
         pjaSEnUvenuZxQBe837QZINoVRDZD/viHrxYj02t25rHljJogKtiwDg0FFzDxwjMeqF6
         eiEtIie3bGQMEBIzMW8MONl68JRN4i2EjScJ8/GSO4Yp3PdbKz3g/DaYr6jAccZpkYmu
         WvNnHD7VCPZjuu+d0UtHmHL8MPRUEXr/Gzmp1KMFs+GjcdbnrOHQLebD1GQ09SRYAkq/
         SZNSxqdGuMh446IRwpBHkn8eZLJKe0t2mXjcZdgdCiS0O/0lDVSktIxEh9CwjPiLA25O
         RTtA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623663; x=1799228463; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=qnvg4JU/XfoNmz1YwNwESSTZDMkWX0oIdPc9fCctGgFsbYSZpECIV2vUouxpzUza6R
         tbC9+MH5+KsXXd24RDE01R2cXt4Q9jmBD1tnrR9b7r/c/MWbdaus7ybr07LHrY0Kj/XH
         iUQj+AKG4KkXPJHPWzu2FJMc9rSbxi0KuDQVrcROJpcwcgmw9Vf72gsRQK33gyGR1S2x
         lNm6Fnl3QbG1wmZnFVvyk1DL3aqWQu2xTaFNHgH+KL8GFdwX3y7itOfsH4kVtULqMeNX
         v//vpo04cTlTaG0UIvkBQzJI/PoWIvSNVoEng7OSexdj2T31mMGiJ/fSGkdiKjPJPGsm
         d7+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623663; x=1799228463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=1mxi3NnvA4M0nl3ikrqKfaSBq9uL5Nohk0oTnkvqbMTV/dYn5ywGn0uYcMHkZzYF3+
         uckSwsP1pWR9QR3J/wpO8Zm3nBvfi7TXw61WOqebN6WHVnQk20coCRza83qyYeVbfIoG
         r9VVUp/F8GzQNGULO0qd0G7DhqqQGo7q0EdG1VmtoT1JDvFKsGsKN4L/dXcZBvHCNseC
         sLBk7aDQx8sTOhGj9JkAN1QlPEwMo5Aoji+Ty7yauvfGxb8+xHGm5JL6FFbV8gCamuaT
         XrnqQuvnRirWHCfeM1wuKwqMM+Ia7/oQ7C68h8GUDKsiGePlcocMezsDc1vPcmEd+6b7
         bOEg==
X-Forwarded-Encrypted: i=1; AL+hErEVH3berHF1/C4pFMGtVz25PfCR+wfp1aN0WOq8MnDihE8g04p+bVitwF8QuUioUYVBBuSlhrlvD7/vV+WP4wdP@lists.infradead.org
X-Gm-Message-State: AB4q+uG2Y2433nEyomfLFJ1+sOqqS1GAdSE2NyCw1vkKEWp//q56dMZk
	VUlYBWcIq++CLU5TXcI7VGUlc1/HsR0P8jWN0YTYC4+YIEjF84N4UqhBZ2KhLr5bs4qxWkmICVS
	wF6y+KRomVMZ5MyCmjpnhhWXqbpUmS/8=
X-Gm-Gg: AZFdTZd1TfaYV540sp+lFLsJyumvW1VucL2mrEGvTUFuDsjH3OrEJifR9REcoNd331x
	o8AVAZYMbty737Rtgt2gHf6eBroH/Iz5uKfw4NHYS2qy5E8NvkhVRWYDWjlajcEu/oW0FULO0y5
	nnQx3jFj/Rrq7rXyKx0ZqmPN8c/j0hVE6PzK/aynT0yxxU3vsl1CXV78fAPC9a6FSw/xexXQ1QY
	HUKTJk+eLgr7MuW7BeVImDhOOLbh7V+fWjUJIezQgnpA9MSPfKLiX5rTb9+Du2IOw5FgcnT0lsL
	9OvPnqLoNXhxlbKwTejobNTLWm1E8gdMTejPAJYs9CXE/n/gQsblVsBpEvoKh7GEm4GhW1V+sV9
	POJ3miB2P9TOR3xnqASrlbUwEufwHcCp62fNiBbqdAWGMSISwCKY81ybbXGXPwr9bunG/yBCMbq
	shAPe1QbbiMqFG4BM=
X-Received: by 2002:a05:6402:2113:b0:6d6:38a0:9473 with SMTP id
 4fb4d7f45d1cf-6d638a097famr8245121a12.30.1798623663088; Wed, 30 Dec 2026
 01:41:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com> <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
In-Reply-To: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Wed, 30 Dec 2026 10:40:56 +0100
X-Gm-Features: Aa3M54q3itKnGPd7Tz2S900m-wWTCDziufI0L-J94eJCnOdUgh56VE_rOxXuTis
Message-ID: <CAAOJLPHcitw_O_-kMBnuCa9NF2H14qWMgfhj94cstrmot+TctA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Guenter Roeck <linux@roeck-us.net>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_014105_657727_7519534B 
X-CRM114-Status: UNSURE (   6.65  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian

V7 is already merged in 7.5-rc1:
https://lore.kernel.org/all/20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com/

--
Sander

