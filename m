Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jvoD19jm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U0R22hIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=; b=jvoD19jm0GhQbz
	O9sc+U25oS7UiToTy28wV/cGay1PsUBB29snqAaf6n5lM9kawqmvFpjwXw9CA83SRKPzzN0/Ou1zF
	8iZvH3CRJwhd32kSNWiyTjgUdSaUFQ8PqB9CToE4EabWvaYg2IflFDhXjJfhPb+kGrg8+q+vRnJR7
	/cll5GUAxWHscBwVZI99sTSI5vRFLQI6FZUo+E2I3SEJ2pGNgidbDqHFv/vK6gH8RtcgJa5HOoDLh
	BPUlLYy/JMLmXpaqNr3iNXbnY3WYnUL6/qEHzg8IVB1HAHV1FOMXH9J0RnJOe4XnWN0GkVO6Ck0DH
	VCywYlRBb70j9GNsMvvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Iz-0000000B9zP-3LpA;
	Tue, 22 Dec 2026 17:05:41 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ib-0000000B9kc-0UEn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:20 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so9541965e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959115; x=1798563915; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=U0R22hIhWRxfgb8lmwNn8nKJtlwLbQPckferCr6/SpykrPrGdfLwyTL6YxP2kPnl1L
         Vk3aKzzwnRfIySZ13jPqlEPSSsTlEmPhq1lPjw+AOOQArsMHGGm8CRtWBK+p3+uyLanL
         0Za2xGkBvHxZKem/74ZX2E9MZm5P4Qqxy9Yju7jPNBE8we3E2Jmev8OMPHFDokgSBpDg
         QiI3A4CY2/KRpS07LD2J168iEnVhYOMVb6t7g+fFDT18Z72binhu2c4x/VcjYHBzG3Nz
         qjltVxsDPxWrXJTOfZ+uwdEc+I7hpBvjdNjkZII5cyR4lcHBWdpqXEWlthnaazC/5gf9
         DuMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959115; x=1798563915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=k432FTiajkqP71SpDZqHH5paKxkFG6zM5gwsSHPxB+dUKIElAn5bmM6kY8HjiFGNdg
         HoWtwEkZ3wRuZgVkCKO9L1aXe6Xgy1mpqmTqM2boIkeZeqy6D9SKOHBD1ZRySpmEzA9G
         lr1PVwK3tlEU9+Mqa1NbSUduzktXKoITew1RbZ5lVu6b95o5wgxGtNNMhAcNd/kSVa83
         EiN5Jkjg57cKvh6dj8C+fNnZ5nlxx17BnxpDe+b1VciAZPvjML6Gz0RiPMuvSTOR9vOf
         CjmXKhT22krlMi6lbpJVQQqV4HEX295uYFXo3IEveQDa1VrF+IoyGNO/0upa+gtS1ujK
         2F9A==
X-Forwarded-Encrypted: i=1; AL+hErH91aQTKgzBaBcpFIMP0AO2i0rrfh5nrDFmP5iKcjW1ySEs5W98JAZZ2JdGfk7pmOcpT4yJMMmdQcdthwHL4a5W@lists.infradead.org
X-Gm-Message-State: AB4q+uG5PZCIwoRQkMUjCH6tP5a6LX2HBTOGGIcfWCkG0nByvWpq2oNR
	7h6CPNZ5qzBS+SvWYqO4GONDgJF1AJIZggxMDsS5pm7gITHf93OXnJKp8i7aN4H+0E0=
X-Gm-Gg: AZFdTZfJV6YK+VwJRCFpy+JlU5gn9d6Kih25UePrf0picowU831pf+JhkyB6t6ceUMc
	kWa04fb+5DVE4/HC+QHpQt7le0ySv277GpizuST2x7kWr/Rlc7my0NSOsd6muTAcjf/xm4BPoaV
	5/eQ5adoEDfufKkrhwMdvXPVp7NFAqN2lgHoVuCCrQMfyztAxOEpD8iA3bFdlT3Jq77wRGZeW+C
	xXVeFhTeYx6wJwPoyp3LwxlwHFjFwi+2ZBLrQXsWZK3qTspkM1m5lc0mCaqs218s56K9rVAQ1lC
	g9/qwq6SP+ng+36FAmksIIde3xjf8h40fk29u8b38n/2OdWvj2kvyt1pm01PwVbNL7N7GgrmA26
	/+ZeMnMHE9qBKc+fnWWiQ2b28VlDQm3J8IeJf7DemY5GI1L9CfGe97FFsoffMCAO0e2xjahXAIG
	GGQaXf63STPETmNKluC8hSW9Y+Q/nM107O6SM+gFj77uEz5B0h0G+UhJd0Ea4cIvXDNP5PQHPQy
	PlyxqhaH8FAyOpR90v3WjrwtokjlUmveIEZ3/hyPnly9K7/iezLw7mQHMEHEXD9dzIDSwPaBMZH
	QfiCzzBQbvOE6jIOSSLpqPvAG/OB4HLplpH/vvIjSzwhgxE=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr49938155e9.29.1797959115083;
        Tue, 22 Dec 2026 09:05:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:05 +0100
Subject: [PATCH v2 2/2] ASoC: meson: audin: extend regmap range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-audin-increase-reg-range-v2-2-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=916; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=WIZu01LMqKvtqbzvEjmOkiZVj8J4zvJWQfD3OQIoYhI=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0/8lmSQyrSZfmiCz8GaI9FHMi94bmeq+nU8ftKxh
 ba2143SO0pZGMS4GGTFFFlYpt/7XVCq9tA44WQBzBxWJpAhDFycAjCRVmlGhk3WlvfiNawF7/68
 vDk2wN+KvezgLf40hgWxZ0MWTL90eCnDf9f0prWlhdmfb5/QzXly9pCLk3ByWc3F6nrTBcnqoVV
 rGAE=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090517_177511_D28C8CC8 
X-CRM114-Status: GOOD (  13.20  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3


