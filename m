Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA08606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 03:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d+5Q/2RY;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Vf8yOtZZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=; b=d+5Q/2RY7EmfBq
	NLuYR1PXY42ZXyyeMUQIAfa+aPhnzSFIr1x2iUIbhNdkeakLtWu2kBK69PYMNvJedVHly1MmWfNuT
	KaLVsVmy2bv/LvB+pK6Sch7vr7UqPlNnXcJT1LskD2HxLPz4LpRU9oh0rP2Wfy2IBr/eBwnFFzWgX
	AsqZevHV4ECn5vVte/1PzTiSxF88fhiVcju7oMgq6AhqAdDd1pH1P9Zi/7JNOcMu4+l2QDp5V0vja
	HYSfpnP9eMFqwaV9QyrtGbVpUzBspp9bASbW/oAXl5J3avqwiywo/9i8gFw/LCf3QXIa8gAaQViX0
	gKfUXwz/I9nPan+HSKuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOJ4-00000003NC3-2m8k;
	Tue, 29 Dec 2026 03:55:26 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOJ2-00000003NBD-0Prb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 03:55:25 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3237439a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 19:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516523; x=1799121323; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=Vf8yOtZZSXj5GjzJ0rIJ6DNDaOw79fw3UV9Uf6YntzT1CQqZuuFsI5PGd1nnHITRf3
         roHOwp5ZIvwEmvCcnvOPo9w1ZLxgIZypzTjNp/JB8bHk5o7peyyozUS125IUZ4PV8hPd
         2gjDC88XWNwgCfT5JBBpob69/7lu70UTLbEBhz3IPuaSJ10zUKO7MiDfBYkh9+ViS551
         jt6wwO7KM6pNNhh5ZpUlW9oy/UW4NQjblpPGlu06OqFaeKzvQXoGR+C6op3pq48Fxc8q
         q9m6oFBUhTLigdy3/J0sWwY/Oj4SOlIp4iacD6fBoV/DsJrVHm/ojcLQOh/Y2Q7/5TR2
         kweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516523; x=1799121323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=Nb2TQlUkkOZEkdE/N+04PJKK16cqgjVkCD2kzFYYRvsffSw1PHh01X/FOuk9Zrw23x
         bwKC2zuIdMg5M6UjS/kXYUqI8V+3XVaxTKhxYi0OGa89GCLQ5xPVOdiDAVu8ALzgSzKk
         GZ+7zTOh4M0BRWwsm7vLkE5TsbbJ9WofnhnZHnR5HJwTWKxQTCyr6l7f7NV5/uBxhRxY
         2pG+diPKeCpIurhWakubcn8AbWu6VdbNW5wgpCNdvrCcpR0+tcA+Wl6YEPC/Sn3BXWz+
         FGgvGK77sJztzP/v1PvWHanQvNZADVNnAxm9iMrFKSp4lVkVWaF5eWnZGp2gbPWIq2xu
         7b0Q==
X-Forwarded-Encrypted: i=1; AL+hErEHG77RMtalWNJIL/2Ut5sfGb3LfVJau9Umkip1AOHwpaZ+98DySeU9v2F+6bOo3EQmQekGrjbr1zyDdu5eW+t1@lists.infradead.org
X-Gm-Message-State: AB4q+uGgoeWc4G4vawhS7GrZui4KF98lDCyd8pY+WVAdzcZFM0ZSn4rn
	oTbnb2UmT+X+jWr6CM9IY77EOr8C+pRa43wFDWILe8ebwcx8KsDCMFn4GdXW7MxBHC8=
X-Gm-Gg: AZFdTZd5VeQp7N9gXUlwBfMl1qgXN/crbJ0QRyeYpQWaD6Y9u5k34Bk2lqjKoz3DdMv
	YooW87VE9m7satRoFAqKxSFe/hAD/tZP6brnnEHNM28NLXIX0hdXKoOCsbBkB3m8m/gzijMfveG
	YHPeC2FjMdSV5JfhqAttmE0bu3m7xdwuNOfaHIWHrAGhDmfariqjc0J7V2bJIulDdGJNJbJgvBG
	n+Dk5RY/pRk5qEDwAvVm8BnmTvf+jkf0qpHDDC1LkuquH5EZNzh0qlvkMLRTUP8wgH4JKKEeq2E
	eaZ8o4+JUcZ9Vu7W+VAggKsjxFvUPz0GXMVnGJi/awN9irXo/nFyPBCcmNTbXyc+wJ/sSTcwD3x
	xfmGtjwEY/QOrnyQJtp9M1iw7cr6PfCYeDYjS/SSaVY5zqY+p/N9Q+lBriBiLkUb1rGBM34I/gH
	dVy6jtq7kWquXJ7BHZZhJiRnPgW10UmuqXZjk6rc4WZpzHcW63g0yp/ToEZTU4uqCqEZtJB0AMs
	xn6wu1afdYPOrK/YsyqjwF7pdYDVATzTF/DZOsmsI+CVpazLfFpkBp/ScL0eJd4p60M3R9THc1i
	NikZTe8W1nCF8W24hSFUEAABsHdgKODL3K4bHZpPWo9LdAIQBInN10mAtu8bvaRqCaAPhZlSQPa
	o3mgpNOacYfwN52fIQ/zXsypet6fE3dA2hdg=
X-Received: by 2002:a05:6a21:8b0a:b0:3e9:27a0:e9bf with SMTP id adf61e73a8af0-430dd0373c7mr20583825637.23.1798516522931;
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm5626792a12.13.2026.12.28.19.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Tue, 29 Dec 2026 03:55:21 +0000
Message-ID: <20261229035521.2429642-1-william@wkennington.com>
In-Reply-To: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com> <20261224-memorable-numbat-of-drama-f90683@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_195524_141309_8C333442 
X-CRM114-Status: GOOD (  14.17  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
> > Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>
> These are not bit numbers but ABI. You need to fix your drivers.

To be clear, because we used the same bits for the DT ABI as we did with
hardware, we now need to do the remapping in the driver because we got
them wrong initially?

Sending this remapping in the clk driver in v2.

This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
the remapped IDs already for these device tree bits.

[1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4

> > +#define ASPEED_RESET_PCIE_DEV_OE	21
>
> And where do you update any users of this? If there are no users, that's
> not even a binding.

I believe all of the users are from non-upstreamed SDK code. I know we
use many of those drivers in our downstream tree which is why it's an
issue for me.

Thanks,
William

