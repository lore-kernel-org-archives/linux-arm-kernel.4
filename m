Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844B7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWMz4a0v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daq6x3N/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Cc:References:
	In-Reply-To:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=; b=bWMz4a0vtBuBp4ExjKYLm2DSUl
	E0f6GKyYbBwP+MbjMxfvH42kQyyR2QtR1UHprv5H9M6zaI+Ihfqufw7OQKi0poUn2lIScElVNDW1v
	fFf3wDbPK1BL1npbVUmcTKWOOvU0aGZF7LNFACUDE0IHPNkigEZb6PjtTThBW/Amj83rSYK+WXF8z
	E6nCeLpg9A9meoJVz/Qq66I55JEMdHU2nr9lEuO3zKHqAP+6jkLO6gAViGX5LbVQ4oYMYdYUw9VBB
	3rcnHXHrZwWO+Xur6+eWTwyPElXNpoy/CPKF7hwEiE9HB1hMUc5uJkIe4Wuj7mHGy7BpZdysUOY8F
	2RMl+6rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajIM-00000007qfo-1mQZ;
	Tue, 08 Dec 2026 00:43:02 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajIJ-00000007qfR-1XyP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:43:00 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so12067951fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690576; x=1797295376; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=daq6x3N/OrG9Zy7tsQL/JKvOJCStl83udRMSeTISRK8u7Vk5xsb8ruUN9cnNCeb0uY
         yJT/wkr6f9F0WWs0Ous0YOrr8iXI3UYV23Whe4YPysEdZEtEqiB+4waDuBR7uBZbjoep
         v3ouNJuueSKaet6NoVIdJq8TgSi4KEJFruGVbNN0JP1ixJRpNgatKRUU/XL6URZxTWuT
         kWpstWbFITRAE9Jo3ftaL3IdBHau/dfggYBLkIk+PHaaxwjkMLUUZulrMK0DCYC04PNK
         lfaGxJfl0G6BFUwPShZTlDB+n84NBqTwW4z9nGynmloCswcwhEtn6maoS5wvbt969lAe
         UDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690576; x=1797295376;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=Z0/AmT2jaU6d8B6Vi4zsHlnJ23iHHPTP5TBRf9EbR/9r5c28vMGZhUxHIsBw1m1Lf0
         tG6rHuHZqkUyENWHoT5XO0lJBZdqjvtTjxt/mcOEFn/9kOvaKNUNo4Ndm6NovNCjiFKG
         O8mwuLu7I0TzflYgAd0aGgh9xVNfAeSd7xT8LV6A+LZkfab8kWdKgYPBu0LqmyBQ5mPP
         fYoM6mmJ9RHacNbZ/UhLDOgPvmPUQi2hSqYUU+4bast6Rbz4KY4QWWRpmITWLpIIN82d
         Gs0/+xf39l/6KArhH6XaH5xUYfVezv0HpQJc9hw5IKkJtu5t6wfr3IVAaoANcInXBqFH
         xUSA==
X-Forwarded-Encrypted: i=1; AL+hErExfshv4QSXUNXyV9Qff+gUINYP7K2YR/uKkcKPt00D9GTs7WxA+ePaDtuMSegSDIqgtpgUjsLXwOurG3xX1vT9@lists.infradead.org
X-Gm-Message-State: AB4q+uGUSB2g6sjrkIZBFMUdL8DMvu3lzxb1lCnVAk+vkXVjKU9xvBfl
	bwTVxgRHNDvtjf4v8QcTzvARXF3oLF6LbCYsv7zyb52V35AtMnYK8dsB
X-Gm-Gg: AZFdTZdGYua0TovEPR8+WCgMqXzC6c0hjxK5dj3FjvUwLfFGNCoS+ZxeJMjiJoAKRfN
	xa5DZS0/GnUOVSLTXeJmQVn/fGFK+x7T9WE14u/Xf34rW2fU+BVBIpyvyLI0AkbdnwEGTdR52M6
	GunYQqBcWD6ewaiF97HueBiBRLUMQg5qO4vYy+zt2sZ1/hiCcr143vQK1xzMp6UDJcRjitER/9c
	fIPF9rOuoTiScLFX1g43qU79exT/CF8ZdX7q+GN+2Lpdkyd86rvi7ejCTD97rqwilxOom7QP+Oq
	0+4BzSSbg2OL1UROKCUoNbRRC145NxNeUwQe3TNp/cK+iLZCADu2mmUuJt16YEooTDBygUQGNiR
	AYfobxv1PcvghDnrxkF4UORd/yIZIZpdf2P38Hugdi8Wt9sqI9eftrKXk3lApSyXWk12xFJcoCN
	80MJ2+Gt/sjW7kegg2joqSnW+A9kSChPGnHC954a4OnUlnVlbEko/0pC23/RqJDBsXesOb8i7DV
	CI4dqJYUZF8+4v4M2s/qazGhToTf6LqV2RYa99crWWqsIQFD6h1uaS74RcJMt+rZLcdyKhqKcMA
	HWHfIZKeMQpU8Xn3wSsYDwKPcNKAHDk8QCdffFi3nd5+0alspH80tI4=
X-Received: by 2002:a05:6512:b14:b0:5c1:b12e:9767 with SMTP id 2adb3069b0e04-5c3861c9e10mr3137938e87.51.1796690576172;
        Mon, 07 Dec 2026 16:42:56 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a96ebd8asm198109e87.42.2026.12.07.16.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:42:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179668337328.43109.6911296838204536087.b4-review@b4>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Tue, 08 Dec 2026 03:42:37 +0300
Message-ID: <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_164259_443914_F0AF3EAE 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

The ARM platform series adds ARCH_CORTINA_ACCESS for this SoC. I will
use ARCH_CORTINA_ACCESS || COMPILE_TEST and default the early clock
provider to built-in on Cortina. That also avoids a recursive dependency
when the platform would otherwise select the clock driver.

The global syscon platform device already has a reset driver. I will
put the clock platform probe on a clock-controller child of that syscon
and keep the APB clock needed by the Cortex-A9 timer available early.
The PCIe gates can then use enable/disable operations on the MMIO
regmap. I have sorted the entries and fixed the register name and
local declaration order in the draft.

The vendor U-Boot and Linux code both use the same seven strap-selected
CPU, APB and AXI rates. Those tables do not identify their physical
parents or the input to each PCIe gate. I am checking that topology
before replacing the table with clock relationships.

Thanks,
Fil

