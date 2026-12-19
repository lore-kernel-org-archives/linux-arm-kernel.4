Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B413606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2JAesxg;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=P8li8ZUG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=; b=N2JAesxgwRHP+wgUmY1r+eb5fw
	zViRdY4uH4s7dKIMWPVpZG0e08YL3cYt7AuLBagDR+WQZEYCzs6UlJGjrp+p8wfBIvGvHeWo2XGXS
	V/dTiy2uGN74XYsDE5+cQmuYDukogDF6M6HGsj0wLRYUV251BQWZVyltgLGjQ/CQ0drj7WvpuddlH
	BRkZ7cvrHIPRuZfiJvenUvtnYBqJQtz8uT9y1zW5YTeB4Sv1Mxk0VVqH9WtDZKITfMaHaKBg28kT9
	FxX/FVBM8D+ZGqhYrtiwWz4K12oZY8yoIINS9eTCy8TDwHZ91HRrS3bK1Wm7aVvh4Xy8CvqeQ65Jn
	nV6zTizA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoSF-00000004Fvv-1rZ2;
	Sat, 19 Dec 2026 07:02:07 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoSD-00000004FvH-1EBI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:02:06 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so1153891b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663724; x=1798268524; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=P8li8ZUGfZ1iQKo3mHXMiRFdbNwVRQ4DVSYb5ypJ6eZb+hpPpMR+KR4z5gw0L5IjMY
         qtNF12nIH0HefMLp1K7C0Q7YSTC4FQafUuf2qSUoq6IWAWW0Al/kr4+iJImtNxUn1ODk
         gIK1523FQFmZrp/80bu8SUqKANJ1Au3rbYnOiJ42cHBn9Hd2XNuIxkHnv0p1zaF/Glmf
         t+X/PoSu1CNTFToMZ+gP2gz9kMrIZ77HqWhFE7UDg8fCv//jP5KeZ2sxsVwYPKN5vfvh
         2QFju9sqllOiZRJzKkQg5T7IpKV2Mhd/fRY8wfJdhILnbwZbv7eRphGNDVP+who7Y5FW
         LVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663724; x=1798268524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=m7tLf2ZR7OvWxnngSXGDpMrzg4Jh2eVrQtxTp21pVHKcBurR0B/YBdMvMddVYc54HJ
         ScQpD9zJ8JGyNYZ788AaTlt/N/pZY+kKhQ9o0fUOeTHJsT9FKlqf1rkUY+nsSQWIdLXU
         K3dbZJoTP9IvBy4iUGumUwpuRFpnqEZInZIKhsJpQy1x0p3x/zTjWO6hLxaBm7qKbzpM
         T2iYpCfGOowHWUBQbgoo5vWa6q2BeuQI8oMTfJRzfKkIszXmvsTIK36006t0f3rsy5vM
         H5gqADfdPa3Knj2WFvJmPUxFRLbcYlZ4OiOLWcuoaUbgyn1JF+UKqqvb0sQft/BsBP2O
         Xgxw==
X-Forwarded-Encrypted: i=1; AL+hErEjD7iRsBejpZboIHLOF4TWb2d5NtHfDHcltfXGBsLcQhb8quakJ8UrdJnWu+DzdPs/LOK7ZSPfGvBy/+I+EznL@lists.infradead.org
X-Gm-Message-State: AB4q+uEJhY0P3A+hug0t1lSYB4yFqkbRPp8gfgRrwYCacfeqgjbcCNlN
	TvXnlnkog1qaCeygZhp+oevcxYi4jDHeLFMfGECJa008sM6Tz7a+VfjzcgwPc3RND7g=
X-Gm-Gg: AZFdTZfJQlibAH9kwAKMjHJSKsXxrYt/kQqQ1MBGi5HeGEyrZa4sFVjeHaOeq8KPYaA
	I2XbzLV0j3qD958f7LeNQSbGLjs1gaQ8qUVAoZfZxvkHpTpkPRjOfEsayvuAhvk7RJu8RcwWjY9
	2bo8BgfeoVmyMYbCE2RyYA8mTzumYzmDCAMirscNjyo4WUmm4yFoN6r716JFA8y95MIwNLPQjr7
	PRxYih08AUARON4VeEG8oVYri/MZsJD7cgSE11oV6JYXvwWYM5Rp0weVPvLgvNNhEynQdYqYT+W
	/6Ifyo/GfCXAJ0CJ/x8o5bcyzg6qOl7K5c1Kw4qimmfc92j56kpX8xeZkJMYDcC7VhGIVRsmuEA
	EpWVB/w5onsvIoap3T9G+QWll+ze13cxV7rGE3RYO591OKjh9o/UR/EXYXgLkvFHcRgQJVYJZtX
	04VzTEJqf1kowsyDfeIDpS0bOwzd5HtjEJGAjkBF94M2y9YBOsWADjeWv72pA8MLNIYMbfWNizl
	oASRUS2FGewpzti65SM3qvzSeyesyMk/LAn0Z5qEVCbynrwpL92SJsH1iTbhAq8xwr4CKLOmsEa
	qecqg9KMVUAMdBm8y2dEUWlA5PuFXt6eWu5S84Z72yCXK2ZwEi2/gnmdoSNvXvJzkpi/YfpafLu
	Z0xsw3EVr4/U0rn2AOSxKT9VL0HTeZVgS360=
X-Received: by 2002:a17:90a:1c09:b0:3b9:bf24:88ed with SMTP id 98e67ed59e1d1-3b9bf248be8mr121729a91.40.1797663724464;
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm816216a12.21.2026.12.18.23.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] reset: aspeed: Add dummy read after reset deassert
Date: Sat, 19 Dec 2026 07:02:03 +0000
Message-ID: <20261219070203.2229126-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_230205_334092_EDFFB6BD 
X-CRM114-Status: GOOD (  10.15  )
X-Spam-Score: 1.2 (+)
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

aspeed_reset_deassert() clears AST2700 SCU reset bits via a posted
writel() without reading back the SCU reset control register. Under
arm64 Device-nGnRE, posted writes to distinct peripheral slaves are not
ordered against each other without a readback from the first slave, so
immediate MMIO writes to a newly deasserted peripheral (such as
ftgmac100 MAC register writes) can arrive while the peripheral is still
exiting reset and be dropped.

Add a dummy readl(reg_offset) before returning from
aspeed_reset_deassert() so reset deassertion completes before returning.

Fixes: 9c50f99c1353 ("reset: aspeed: register AST2700 reset auxiliary bus device")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/reset/reset-aspeed.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/reset/reset-aspeed.c b/drivers/reset/reset-aspeed.c
index 1cb65f02fde45..b525475ed4aeb 100644
--- a/drivers/reset/reset-aspeed.c
+++ b/drivers/reset/reset-aspeed.c
@@ -182,6 +182,8 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev, unsigned lo
 		guard(spinlock_irqsave)(&rc->lock);
 		writel(readl(reg_offset) | rc->info->signal[id].bit, reg_offset);
 	}
+	/* Dummy read to ensure the reset clear transfer completes */
+	readl(reg_offset);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


