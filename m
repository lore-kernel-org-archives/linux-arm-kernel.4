Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1573B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zMNNqwHp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE/8XOyW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=; b=zMNNqwHp4kyBIS
	IPYlvK81SHX3YEw6UwDB9WstvWZQXe+RtElw/liUk/ZOmtqLXe+zqKsdRMNQuY8nfN9fGbI+PtoBI
	d4tjWee4rP0RBBnmDGyn60tajooeN3HKvFf7mAvtbkW0Cyn/lwCgBaOGtQEXBwy6SH2wSVuURvD/p
	V59yFTxNCwkZrVTJLlbl9z8ZeuoWMRSK9cgnmF2ZM150i7MoCGmPIO0RgcDcpgNTOVhUR2GaZOVJq
	nBqpH/pNYzCxt/tRerQq4H76YtpMV+lgFpQ/+X0rFWUQKlDsYfxnrJor885u+/tF59w68ZRwG0qJb
	2juEky3wtDATs9BWlD7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfjw-0000000Aeyv-3HNQ;
	Wed, 02 Dec 2026 08:31:00 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfjt-0000000Aexn-30ah
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:30:59 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so589601a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200257; x=1796805057; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=bE/8XOyW3Os4P9laKXR5bSXb0hbh6uWnbg55uXXZWqJHpsiJv/xF0NvT488tFo+e1/
         oKJ+uEMMtrRvp2wUVwTcsCzmUn+kJ+c5xU1MV0E79OiCSDBQyvSUo4m7NN7Eyficsfnb
         s3ySROqs4nuZeNqx18vX7KiLJuKPsSsPe+DbG2Y6VgAIU4bDhzakkoaszgwY7sszHREn
         neBn3OGSIDoEKain85h2JCrH3nPGZTeusgJuTnVGqLXhb5PgvS7IUlApl0RVFa5T+unJ
         XkV0Vo93hS6ukn9PXpS1GYHp8KWMETQRrncEYdZYqex9Y6ii5Bd/5ul6pS2IGs/U0qGf
         oLgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200257; x=1796805057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=w0jw1SnUbqHRWnu9EqM3iyhQf0Rl6eG0/6pUImlDE6LkCkDG7+73p3Cyx55NI3rp72
         SZpo1aePDxFf8TkMp0NqWN/7zIfZe6ntkjh8Nho5+JJj0EMgyDWImYF6Zoi47ZS7Z3Ik
         YToZnFzvyXqsKcQWK/GNo7wm7WlQES3FF1zx5Q2/dXHfM71mrvy2iU07E6X3pN0hfs93
         CB+RcOmnnYj2KBLVp32n0Ri+ka5oUaAs/DLanorBpFrvErLDhjkf3fvLg74MYzyPbE/Q
         HkySa0ter/mRkyyeAd0zhb/VGSRr1hI2Q1ejMCOoU0502S9R2s/MFppOV94daB3j/qwT
         oOcw==
X-Forwarded-Encrypted: i=1; AL+hErEcK8anPF54fbNSIIthpbezho9Z7ntxdMU5uXgnDAtcWAUGhA0JXTPZBfMMW4c5eXfiJD9sE+yQ+GBQcTdZD5Xd@lists.infradead.org
X-Gm-Message-State: APuU4Z/TRai3zZ6YWkrckJs0ICsaov3IsYATVlg0dLvBCPmxdDGC1wQg
	775jzvHfDPm+AWmRzBe9Aaia0e//ntRR8NTQe0/0aETBr6ppzz38pR9S
X-Gm-Gg: AZFdTZc4EpfgxxtZwaodpM7FWRMe2nSXUAEpuDVA2s3YiXqKtJJ8iOEDEGSCdFW8/zf
	p+2oCnyGNxs7os++k0p1f2kKIiRjJaBo9HP8/rK5cfV/OhC9ycPdXBylSVTwbVEfPRdUHyuXCE1
	ziJpBlLbvCN4VjysHkdTQXBOvSZrcxD40+OWyTTxvFD8iWULQfTpOhBpQ1LPWVw2cQ6NXUZBkLT
	37dxVjAcIihtLKzCF37wLPieWx03RzPugcnx9yl48VtTi/Zy/k7j0vFXlIWUJB16HqZ7w2Y1WR/
	e0/BYgN2u137+OrG/fBn5UnhKMdRwcH2hFiB0WcMQhXH9JkQguZlPoqrZKSaSeGzW95LI3bOzIU
	X5BOgHmjR3d13xZrAWwwkpX1tYf42QK1Z87OC+WPLwEhvBXYUmVazTFCR1t5yIY+/UKdoG9GpYx
	igrgswwcHN4X/4U6lqR9WbWXtx4d1dgGxElcZbvHlL9NIwXFgH8ol6OacmipeTvLZGSjIHxLD7R
	YwN9S6z8LV18fkJJxnoA40qEfCrCKHLkjv+ElioG4x+XQFirXLIHWWmbkMsXO9GzZabo36Np610
	K4AAowQ9eZTOwLxbQu6yuRaoCG57e30WA+LJeg==
X-Received: by 2002:a17:90b:5546:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b41c935639mr43255947a91.46.1796200256870;
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
Date: Wed,  2 Dec 2026 16:30:44 +0800
Message-ID: <20261202083046.13304-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003057_766764_D9E277E8 
X-CRM114-Status: UNSURE (   9.18  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0

