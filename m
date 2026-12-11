Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A2C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 21:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNjXqGnz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOQuQWK6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=; b=NNjXqGnzU7VRLw
	E58O5UZl9QA0lQIuyK2qj7mOax2Wz8BLV/TRG/mlM+YeqUzIFdeARFJ4Mkh2ovulgMSOTB+ATUkMD
	Gs6HnFgmcugSY2Za7u0ftJCz/6psXSeA2hljvG7jkl1eo5URhJWEe9hoSt1uQXRRSrizw+6uAbyJr
	37grjpLj5Iuouf03+tkaaKVvXmfh7cUxI07jzg81fIFgOifTswgaaYvWoqcRrM89g62ns1UH46RSc
	nXsjBI27R1lfqJhcn8AKfJaUyDc5BAdzvLQ7EdGS1TagLadpdMtsWMTSFa73hbzZAW8MCklNm3T6F
	G6MeKM7A9q2le9i3gKZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7sM-00000001zLN-1oH9;
	Fri, 11 Dec 2026 21:09:58 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7sJ-00000001zKi-0ppB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 21:09:56 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso12257965e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023393; x=1797628193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=GOQuQWK64Ml3cfhKQmNeq6tafpcZz9pX+Klx5UvV8axE6cNnnyDA6qyLUNqegna07P
         d+JxAZCRJqdrr+FPKX2X22YS1oGihGF0FyDByrRoubOksyLeX6Dejcvl6w4j93Ybil/z
         Ad7wdUnCRnoTlJq7yZsunQ3tz8YHeKSLbPR1XpRLNMLV5VHF7LWoVt+ZFh0PUw1v2BQB
         tDFrFaZpI8viQkx8LVdKBO+HaSUW2/8CCRapI4iCiex6CndISd6mb1RUtPHZe9V6ckru
         YMratqryDSFJUsumhVN196aIOAQmRcQD1g/Q2EBuRUZG2QYQZ7sbxzukDc6clPFL/Gbt
         C1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023393; x=1797628193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=TauVcwBOM6sHnPbyVCDDMmZW2bxYvz0uqMsnPoDTkkQJFdBNEPXpynMYVZb4UPcPIF
         NSurx1wOzfFuVUOcWvheCCLgdt8ujR1P8syvHQZxOCo05vCh37aoUFpp+e2+hRbl+QqB
         9QBPwnImc9aJcHeI6w6vpCbZIYryPBdU5LXo7c97TyY468AsafbKUcRbGAyFRZ1eQiWa
         OHmeohChbF7m4jv6alHLvN/wjjT6apS+tiSw/FUNJfHbgPSW8hHXEc+r1nsWuyQ4za8K
         Teybi1srmMI/x4+oZiIhzbyL+Ldn6u+MKfaOBlKPR0b/FSB6HywDnjNWuwNs0PBZyD00
         5XWA==
X-Forwarded-Encrypted: i=1; AL+hErEQ7VbNyWXjkgoXXKXbIjLrMkbgo8N6yzMt3SYoS/5XMuiHKU3M2BhA1invJYoeFqGn5SE5ATqq1WxaMOqlUe8Z@lists.infradead.org
X-Gm-Message-State: APuU4Z8zDS6Kd6QrFzhR3mCMhqyUi4TlxhWzT8+JwEAXuJyNUyNvkvKl
	cTG3cXSNBegMsCYkVCRf1oVgxmFdxOUqOzrxqa5MwjwGHCazWsOQ+nz/
X-Gm-Gg: AZFdTZdHv22LWi1SvH0wj6udY5PeRUMOZdQa9o7BB6SUb1tj1dWG5rPWGGJdekmv+Xv
	xucjIwYVGk9ammntBso05kbtF2Zl4UNSMQkX8h56miAnygXZzoMuDNcGsQoRQU769APk3u6Rv3K
	QiA4kD/b41M/7ymakllEYLJJtE+ydfa49CRL03R0p1k6VjcMfveizzf6Kf5ak4d7qWGQPOtAvFJ
	dSuFRKVGthqtSCI15aV4Sj6b7/t4O2mc2Kg6uHSexBRRRl+7cdBbRyHZGVeN6Kdmfj0gYHhmf75
	RGW5BJj9BDw+u9f6JmcqzL81V/XUEif5V6jsFp0IX1HqTBitz6STN6Dq/fBz/px8+7V/AFkLwBy
	Lz6XmQKqL0nVI/UZYmrtdMefsSSl/CE9XenISJqqJOtqSwKjkTm67TpEHY2VrT/C+P9B9sPv2Pc
	m0sfj5m2T7z9A9yaMEhS9ha8p1l1jt3o7mf/QVmU1eZU7xKLwuCtZuPWIA3vAjsw/fep7/DUAF+
	0LuSPXndXv5Nvf7TASgWVpZuKy7poYLJa241pu8jNc3KXg5Y+V040uyS6kpgnDufNN71GFMpDOz
	BryoJ07gWoWcRI2/E5sSAZGC5y/E5mTHVq0QrWHT9tz/Dl3bzuo=
X-Received: by 2002:a05:600d:82e9:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc2f602b73mr49191265e9.34.1797023393079;
        Fri, 11 Dec 2026 13:09:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm58700565e9.13.2026.12.11.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:09:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 22:09:50 +0100
Message-ID: <20261211210950.2537003-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com> <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_130955_254146_9DC645F6 
X-CRM114-Status: GOOD (  14.60  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

On Fri, 11 Dec 2026 at 23:09, Daniel Palmer <daniel@thingy.jp> wrote:
> I'm not sure what parts of the SSD202D you are using but it's (I
> think) fully reverse engineered now including the DDR init so you
> don't need any blobs.
> Maybe we can work out the bits you need and split them out of the >700
> commit monster branch I have and send them first?

I would really like that. If you send the parts you have, I will
happily test them on the Purple Pi R1.

I really like the idea of running the mainline kernel on this board.

The board uses the UARTs, the SPI NAND, both Ethernet ports, USB host,
the SD card and the WiFi on the module (on USB). I have already posted
CLKGEN, pinctrl and the SPI flash controller, so please tell me if they
overlap with your parts.

