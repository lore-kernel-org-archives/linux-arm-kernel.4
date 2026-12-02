Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB85606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJY86y1P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AiPmxz59;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBgSEjs6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=; b=bJY86y1PZfw9JT
	SAyIeG3ZYfEwRbGhQRDzxpKAQsBJt/1o1FCjlc1QgWLK/keJ7AcN9See0SpU4RXisaUNis491PaaO
	Qe9A2r4HMcZsrWFnTjfKHeiq0+EmbHF9CvySlEUT/j+zC63+ZyRUeDIjiOnnxZAI2z76y9qXgVX+n
	EgQ9Rw/dUX/ZDIaPzmVZHohC371Msh08MVazgZGcEAr+QSz4PW1GzfXzEQF5Gt9D5T05RHeXlgW7U
	pByrCxPPHrcnoHw9LzA+jST0CbnGsdCGqkm8UVwXXarbFcHgC2TzM57a7QNxGsDOh3LdRE+MoL8Rv
	CmJf9kGAnt8PFGbP2U3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFs-0000000B1cR-1mib;
	Wed, 02 Dec 2026 10:08:04 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFn-0000000B1Qr-2t2q
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=; b=AiPmxz59/uwLXEzmufFgoTOy0M
	xMSs4OGSNujua0T6FNkJ+4UqouRmZPLsXv4QCRwQD+XFt7t81bdFKoTTqzYFoxuQnSMwQBAvvxCa5
	jFl9xmGsyAcn85Z4bD1En+9QXPC4g/wbx1JjfMZ85fV/Y/bvVNAnJ1FKdwyW72aouVmUuJJfDN99E
	CftHi2UuGbsOr7F4GLvYmwEtrIeo1fhv80T95ED/KUuOI7wJPxsN6mjZmxdnQ0mE92KFrBT0tAdUB
	wHCKAWRMF223TumrSSWL4P2c4oTso903uQxdeS7PFCv8ZjRDXyU++AbbuwcoZMPnPfSv6UDdCZd7Z
	OOXDm8zQ==;
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFj-00000006Sjs-0VIM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:58 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48e47347279so7857964f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206073; x=1796810873; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=jBgSEjs6j/Ti0Hc8FMCxv6+Q75/h+OuUpDNPDJbcO+3eTANTTVOB9r7s+nxSX3m32W
         7lxKsXI1nUK/gnXTrg3fYQ18/Sv6/QMUf7L+Z/UWAv+rK9GPNkngikN1SwCsiAiBn8wa
         OJnOfmKD4ltbbh7PEXxBxTq99Ht5n5nuBzX1KThcD8IHZIo5LsTNigh5nXCKpXwYJ+yE
         696IoX7vU2/Ou3UowqG4dDcGKIlnLASnnBfWiUwY+hgbdJoEcroGkpCKeW/HIQT9iLec
         1kvt2ivNsDCKgcvozNZfTblNHqUAYnUH7KDtj95bP8brov/dZpV+Zl/+xiNnRnn7s045
         0YDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206073; x=1796810873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=haY4jz9/fw1ort0EPPb9EG874bGK5wtwdL0S7qBMyk43zJhk2A1gQypib3JXZUm9/8
         1Q5YpudtuzHlUlIcHjbiEprx8d7GiB+1wiPW/MncaN5fb37s1ou2Jogx/TmHVTAwEA0B
         bTTG4g//eRzgR41VVA8rKB7VWPmK/UPbo6kbze1O2j/GU6Hcdr5ibda2H37l41mEUyPK
         drtu43Sa1Qwpjw5kcab6ocZVpvssk1X+A0uVkodiXn244WABW2Y+lYovm24jU7jwhVMa
         inzY2IXdI2vguZZKbLa1XHzPpwcjbkXFrXtWogeZR38q2eR8MWNqy7RPCFqzDc9ncx5K
         oWgA==
X-Forwarded-Encrypted: i=1; AL+hErHf/WRsmbdMjnSZNx/+beIovUtTjfTbBZfmwpwUB4lyw9nThVmGtFV1eXqoQXSsNQCYf++/QhgsNzRUpi9FnXX5@lists.infradead.org
X-Gm-Message-State: APuU4Z9kD7Zg5BujB1qWsuocCu7xDcId9GJNRneh9ob5VbNHxbRSvVJ1
	A5OzeajkdckUMYzHZXoq63fs4TDrb2aJ7Pv1klIhb8WgdXkHW6w732y/
X-Gm-Gg: AZFdTZf5HqBxBrTVZtE2UOOrAz10bGjvpMX9RkL57kpkpqCWX4qdvF2fCh/blwPX/1i
	XwXIcoPqUXPp8d/6nrrsJ3UpErERJLmLEkANfkjthleMVrEPQIPe+GBGMuZuxGarM2CY+Wz3u+p
	4y+7Dpjf93NjOGyrqFwed37Fx0BuD+SXLTG8zpPzfrnis722IMrKhQUjSzxLdr2qoB34fRNZkDH
	LIU/5buAKIhuHtsexxZLuT1ZXZGSTWWptvFWz7XhyiSiboKiVfe7clnHC1aD+dPU3VbUHTFdLFk
	7HQGvrXFG0umtWNR3RL+h16eOnl/naOuPhMucOEX74/pEGozWeligtb7W8OtuWc71kd0+6uqPw5
	uAKe691QKNBFjoqntBKwgoA/UcY9O5ZBKrFJMBND+BfR8FAS7IhJLNNRyINxOZFx8NFKXFULI4w
	7+AImrbJkvQ+dZso/ZHh/ZyWh2n4cyc+kOZ1P+WTtC27wu18i4zsMNjfwoqewGHYdaeVMcNsHvc
	q6J7mhziA7YymMTqvn4pmSL1K+jBrAhh+thd4CD0q/3d95iUI2aGuPnOH6bnx6M/TSDWhsBVdxI
	HLm9OzDEaypNU+42tiP3EOWwmKvh8VdkLDAq8EPYD3xKfQ==
X-Received: by 2002:a05:6000:2383:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4abb6d04250mr90832306f8f.44.1796206073197;
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:52 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
Date: Wed,  2 Dec 2026 11:06:55 +0100
Message-ID: <20261202100714.115460-17-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100755_200524_BBEDF69E 
X-CRM114-Status: GOOD (  11.27  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 0fb0da20e06b..08d89db14788 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -290,6 +290,14 @@ static const struct meson_pdata meson_g12a_pdata = {
 	.support_192bit_key = false,
 };
 
+static const struct meson_pdata meson_axg_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 3,
+	.hasher_supported = true,
+	.support_192bit_key = true,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -299,6 +307,10 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,g12a-crypto",
 		.data = &meson_g12a_pdata,
 	},
+	{
+		.compatible = "amlogic,axg-crypto",
+		.data = &meson_axg_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3


