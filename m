Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADE9606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=trpBStlU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/n5dVxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=; b=trpBStlUgngEgL
	PlDvdNov5siLk3dt1kmU5KCPfQORLyqx0uzs2hgENFJaP3doC6E9g/Ds9Akw0/20JB8itVqRsDm4f
	FHhj9TdaSCGJnyNVi12F8aMmFbzF7VjWQ6c2h8HAy4KW66Jvoif/Zgz5iVkgxpMr8H1JFWKSiwwvV
	MLHaZfqpT1zb3Lsnf0ksdhWqHnsW02XINpwdnqsbLBznsoqgDqxnN3tEuTp0mVoD/0qRKjRNA7cMn
	IJVi/auE0BTCU5+9LpZDvl2JooGmbBRY4OROVlmkgEXrCbYd08N03WG/zrycwP7EpTlUgXOOJAGN8
	W60w/zHYBmsc3mkuny0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc0h-0000000Eg2R-465r;
	Thu, 10 Dec 2026 11:08:27 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc0b-0000000Eftk-41Aw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:08:27 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38190551625so3098237eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900900; x=1797505700; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=i/n5dVxhe4P3rFviZUxuF/IUAhQFzGQh93DA6ENg8aebKJnBYIcwb9GRSWIP0jczmJ
         k/Ch2YEOUip5ZDb971YawhMwv7LZvn96SCXkxEWQQsxMIXbyNgVs/rpciIZOLYDDRiXa
         cReF7lMue90M6mQeWryt0D5tD3qMY6k5CA56DJEq4EZjDsxpEWrDsjdGnj6+GCm/4Q/B
         UyJbHjz8iFW+jViSgxvsBGY2UMm/MUVkEKBE2jXAXfbR3XW7oFlaTELbX5PA+cmHJ0bm
         lApJW1nAMSAMeYS3qatwEFUhXLC0lq1hfK2171iXiTPpa7P1/wMmdhjnlw5sbQgiQpq1
         dsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900900; x=1797505700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=hpU5WVzUapfBTDzEPjXQdvp9GwgU0f901DfJi1I9z+t2lF8XrHbumdq2cA/TyT4TeW
         3LL3fTLuD4FD8coB5eqpSC95PSOhkMQlEUJEAjBji1lan2yFJn49bp4tm5uJsFrL/UI2
         VQzwpadJIycG+2Xag7U9fG5Jj0fEQrE6d9jNZ/UA1hHI8ERpt/DA1BHWSoZpiOF30No9
         6XmCHR+6tfn/zZmg7BOI+lP1W7MTFm3gLYdhsqsJBVGZLOp5PZ7zkBT6ZPKDqT3MydnM
         hqp7PYGTRlli1svfgXQ2JHgcvEhX4yw1JX01/w1+aFt4X5y2nJcFOlsv/ArHwTRGr7iQ
         qVNQ==
X-Forwarded-Encrypted: i=1; AL+hErGaK+88Y1THEyBt8Tc38aaR5vORpPDsZNZSQo8WB0gqBVBuUp2xFsBB+B+GXkuilcwFrA6vrDJuQdGwYllLl1mw@lists.infradead.org
X-Gm-Message-State: APuU4Z9TYN1m6A49GY9OZYo2pkT+TZNt0X0k7HxDXR5FRbSE/IZoBpwk
	LKkQfHnrW7OjeR05z0yi30bMecdDJHfSLrhQcnJhX3yfagTAdtWpl7Lq
X-Gm-Gg: AZFdTZfkdAUapGtuv1D1jgmFPWhHY1Ai+qu0AaLX54X8i+w1JYMLwc1WAWo1YoMP1W3
	/ACNIHAR2gNIZRSVCB4BMWzUgakz3v6b6xTLbkwDiZrgJYuXiXbfWkjeKYQ62seBM8L9+WmuDYH
	R7wbcnwvW5T7u1pojqAEvinBiKsvFtbg/XjRfPn4Tt3j68IBJ7XgzvY/HgwZU3bFu8BlDJOmtB7
	NMQerRjxn3+29BFy1vKMZcZcTV8o8m8Oskn7ApsZE519hkCjOK1O0TfAM6LX403inp9v+9UhiIE
	UoXvGXzMs1temsWtZs7B8Pfxe2DshfSy2CFrFHt9vbqT3L6ktn3Rv05yj7MkcgxLXmwRtbYxtUi
	IHCwxwFaglKr69SeGygMkDmobHG8X/UmcqheXq4mx640NZiBavcf5j6tBxxktayZ2tjLl9Eey43
	jwHkDEzRLhufiNlWq1mXLAgifz1zaUswOviNt6DahAaLfO9R50YBzd4ZkhZ/020/NrbNz2kIl5A
	GrhbqfQOMFEZbdP5kl+xwqWb4HoR5lpI7/P0kXD5uUusOanR6hRPSyndTAiOzl+TsRZcU9Ctw2S
	gFY6G2F3A/l5WGK7zFWvmkWCvdLqcqysfw2Pgcoe5IpvABYnbg8RpmzLoo5jzvXKqsSapuKzxwm
	oEOLiy56YaLojACb5jvHbzd+hi9Bd6evDKHKJ1L9fDg6st9pJ
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr4965925c88.39.1796900900445;
        Thu, 10 Dec 2026 03:08:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm16197035c88.12.2026.12.10.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:08:19 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:07:57 -0300
Message-ID: <20261210110758.24517-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com> <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com> <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030822_161193_2F3EF76E 
X-CRM114-Status: UNSURE (   7.46  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> So are they compatible or not? Does the device work correctly, when
> bound by d1 fallback compatible?

Not reliably. I originally kept the D1 fallback because the A733
shares its register layout and basic PHY configuration.

On closer review, the intermittent USB1 enumeration failures with
the D1 SIDDQ/reset ordering and the need for the OTG bus clock on
PHY0 make the fallback unjustified.

I've prepared v4 without it and will coordinate the DTSI change
with Alastair.

Thanks,
Vinicius

