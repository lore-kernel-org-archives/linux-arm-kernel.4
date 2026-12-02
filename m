Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C3D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0jDdwR3j;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ms8GhLa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=; b=0jDdwR3jvi3YYxe3LeSi5HHtsY
	JD9dA59a9zGxr73+2lIxZMJzvGlPDYqhiUJKjqz+9acs/LPvMgzJX/HAuYyvRYxabLOvDVxoqJ4Om
	lOdcO+HYrQoF3275+SAtCv5hNL7LipcYKxETNmCNsqgFKFB1MGAdiOFgk5haPoIR77lLiZSqcXOet
	JUtnZyzKvnUPdtyx718qdonPxGgOf10JQvlQc/HJdxfQThdcfsKPebTX/UKeJkE9Xfxt7vildha51
	m5nMpp0Jf89GjIufT1MgPCTQYh6+wdLr4ok7x6D0e78Nhn0NoZ2fQgY0HgA12y+/RZX0FGPwYYPRA
	WsQEBrUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgld-0000000As9V-0inf;
	Wed, 02 Dec 2026 09:36:49 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgla-0000000As7Q-0jJG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:36:47 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66471625e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796204204; x=1796809004; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=Ms8GhLa+PId2ZqMCYP6y9sVDvExFrZDwZnXr6JiAX3AwspZyAZSfEbU/xjnc5TKDbZ
         dAnm2k8cSOvKDPV+aUUCBR3Bdq+sgAkAar7ehTuxCnX3U6EQndu/zxZSrQIuHE5zoDUF
         XcocNIkbzQgNfPdK2GAbVVFC8RxDfIC5ysY9qVp3lyQ5ihqJ3RfMuaE4FlE7IPJXWL6D
         1T5deu68t8bJqH5ylKcgFT9A1vzMs37bUo4FYxHkiIfhsM6XMpDlRRFBsZNl+ndUuovs
         5kYy+Jp7tpNk52UzPAZH8xQmC8Nj9QM66mdcH99oG7hcT0VT+w7SD0jWnzaQsdycKP8o
         2PBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204204; x=1796809004;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=dh9V8DINeZ+IY1gibFkvnKwe0tU74VOoTtfp4mxazEIz0YrpVJ148Oup/CAJYXLKOi
         Kn1OnaOvGYK8b+FYqifctaAdu3IlV2I/AP2es7UgDGVjyNVG1uI7I0iT3qHq3sz8qbRu
         m9vqGMt4EG8crKSpsy1BoN/+6HnFZBTL89vFQWvRCihCQqUfbNq5IQofWZjclvu9DeNu
         ChKxaugGFAHT++6Xu7ixOyoB7DBLZpWnB/2dY8remFIiLHw7eknbkGnT+cRA+51n3zix
         eNDEYZhhzrQ3jgBbQZ4perlECTe423uCLwvnhYM+faUsPd991PrC10wIQi4hisaHZ7kW
         x8UA==
X-Forwarded-Encrypted: i=1; AL+hErEZNOpmcuDK8b93W8V56CMtAmhsSNU0+WrP5aRiMkGreuSur4BusqLVivDGOVS2PhydhXlMdcm5d22Xyg3bqFHe@lists.infradead.org
X-Gm-Message-State: APuU4Z/YqhkFFTmwRNkd3pjGoWu/UUJFeOiD0owv4BotHylZgT/poT5p
	vwBmUEalbJJ3aFDvZ7ZnYhAcFbyCoYfnzJa7DV26BuBZutpbsTnRCbg1QoxWP+zN30E=
X-Gm-Gg: AZFdTZcoYjZnABHgeQdCyXLRjwIVdwXouLDUKaj0u1T1o+Q0r60NFACVCI2KZmVJjdd
	qQfoBeW6aSlIkN3IjOv0p81i+E9bSg2hyoty1CPQ4Z0VqhBaw1Im9ldmc3Y5bWI4Kyypt6itpUU
	u4GGy51wpp9uAbuzfpEd4ndNxtzMnJYsDPXBqnRfGbX9WXwWNcrx98ck0zq7L/L0YxqzV07Ttwk
	opmFXcCvDKOwTJJYDtn65nDlLs9rDxnsazK2RA1t/D/UN4OczHiiIGbjefaRYLGiB2oBzMOz2gM
	wAqr/jripThkwBjqM4Q2TdCvsHI7lWr4cH5RGiI1ipOWT1moF/NYvx6mFFwYKp+9zXWOVKMJl6t
	Hz20/bRqDLU+a8N4RRVMKzqcep2eMROC9d0F0yW+pj75gxXWoEAjNVCswim1HoIIweeaBmGHzGS
	sk9wFFFEka9+ci6mv0H0lCk2B+m06yZHUFvJXl4EJcEqr6J3b015F0aOZ2E6CMKw6FQe0G8rBrx
	jkADMWScMfd4vcgbzVLxcUUUaS6BWUnttXDFH6GOHzHjiuO1yLyp5XJMmIEiStnkNl9SZ2K2uYB
	luJO6f5TLyerkoKIHHyWTIrr7pSfFzkYJw==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr775567185e9.3.1796204203864;
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2017854f8f.57.2026.12.02.01.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Message-ID: <9f5c1c3f0d47629e8d397233ffda1a0b9bf81c5f.camel@linaro.org>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam	
 <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, Joy
 Chakraborty	 <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, RD
 Babiera	 <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Wed, 02 Dec 2026 09:37:01 +0000
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
	 <20261130225428.99361-6-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013646_237555_A6A8F54B 
X-CRM114-Status: UNSURE (   8.36  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-30 at 14:54 -0800, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops=
,
> found with Clang's require_explicit_initialization attribute.
>=20
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/phy/phy-google-usb.c | 2 ++
> =C2=A01 file changed, 2 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

