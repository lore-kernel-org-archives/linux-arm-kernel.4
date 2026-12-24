Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D5C606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 04:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0yyVfZwd;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=flL6Gdsk;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SvBpxP56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:References:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rLJ7QyJLhVaW0lDzF68D45ldqdLp19K+6/9iUm9Tbeo=; b=0yyVfZwdxZPC7Y
	20dFUR8JH6522X36zynlRfRX6Psir9Txxz7sWdrWpMl9lWsdNrjVhUTqzkcjgwSZoDKpU7T2SFG8j
	VYIpWqmjrs6indJbWkYwz0K6Auq1iHMaG2J0PqXi0xIZEqsE6quu9bUMY6RP2qFIHN3GRN6iQR03K
	Lk+Dpk2fY9J5NCpi7jAdZovEH7MMRZwKmq8YjNapVgRLcHtlYhmzMxwpF+l1k0VakUVXtEgh0XEjm
	ZVLv9cWKcKFP5Y0dnb7gU/8+Sg4icjaOamgLi6NnsRBK8r7yn2bqaRV5jTre9ut6fWVkUgQ/xNNGB
	Iu8lrWObnOmshLR5sfqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRw-0000000ESEG-1Fxp;
	Thu, 24 Dec 2026 04:29:08 +0000
Received: from a48-60.smtp-out.amazonses.com ([54.240.48.60])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRt-0000000ESCm-0TyR;
	Thu, 24 Dec 2026 04:29:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=flL6GdskfnSWhEB5xg9DyANrWQ2ph02usAOXqjkLHOTRaOefrDLn0GHIDXK8ow1e
	xBN8IHPRGExrqGsj98J02LLikDYMma5xQh8vH3VK2dFcEPZY/jChLtmSqBh/+uZ44ok
	XyIjsFyPJP+Fv/NKXkcJ4hzKfcsxra6n0viMkTc4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=SvBpxP564YCaCd5+Qp3QiP0FvJ1U5IAg6613frYlKKTNWQmYPZLCTMJHNX4B7TDJ
	BzAahStdFD4w63BxA8xdGPPpiEDdHFKgIdgEKGXEfhuGozYR7DotxG5kN1S6RuiN2L4
	WP/+2R8uRb2+tCFY9Fw2Jb5lOSLGoVtqMEUZfq1Y=
In-Reply-To: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 04:29:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.48.60
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_202905_225093_696B03E8 
X-CRM114-Status: UNSURE (   4.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register nlnet for the community-developed XiGuaPi boards. The
project's original firmware used NLnet as the vendor name in its
build system in April 2023, before the V3 was introduced.

The letters NL may be the pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li), =
part
of the organizer's online handle. This derivation is unconfirmed.
Keep the prefix used by downstream firmware to identify the V3.

Link: https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922
Link: https://www.right.com.cn/forum/thread-8302811-1-1.html
Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af=
2d66606044c3ed8401639
Signed-off-by: Arthur Saylor <me@asailor.org>
---
Changes in v4:
- Clarify which project uses NLnet and document the name's =
history
  as requested by Conor Dooley.

diff --git =
a/Documentation/devicetree/bindings/vendor-prefixes.yaml =
b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..9f41e283f651 100644
--- a/Documentation/devicetree/bind=
ings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-pr=
efixes.yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet (XiGuaPi=
 hardware project)
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":

