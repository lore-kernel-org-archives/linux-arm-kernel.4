Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB22F606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZRKrY90;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3iKEd7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=; b=BZRKrY90N3K5oq
	UtRb1HWk7qUZMCcYHMaMff2lejLojlceF2rNOqgvoVp424PyHsRKOmmo/uYIZSet6E7WgcLpcpeiu
	QYjua72kBAWTLoEP5tvB9KDD1UcAN3xjq/EN9m1lqfC5nsz9uCRNgNxedH4AbY+aZNJnzoSLQQHzp
	nfDGiUXAGBU1m1RsyJabd4y3eYUTzTiWOM5LtdTMMngs7fzosZ8kSkz1m+0K8tJybh+rK8xU0JAlu
	DfZEACyTiPZnIXgxSP4DJ7bad38OQQZdTCdEg7knfGljsNMt/7eiLaiPo3IYfpw1y3kcgp/31/Yln
	sgDRPvNu8EjQPLdcZSww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwa-00000000i8r-13s5;
	Fri, 04 Dec 2026 15:11:36 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwD-00000000hzN-1Gvv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:23 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c51373ae637so128602866b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397064; x=1797001864; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=O3iKEd7BsAaMe5eICoak1FCtBz1CBy0eNA9mNqIj35z9luHB4b56FmdVQWvZltvv8K
         Aar67nZJ5oyE0XQ5MPalPJoTJ+l+kC29+Cv6nH0K8n6LPTipJW3KY+Em40XfgiqtyfCi
         wIPV2rq3dzOuZ3WIbdhkGYBxEgTbenme/Mz/CLmOFflm2NIl6VTG6CWL2YE98voSOtW7
         KCDnClS2G1SIVC6TG0OGaFLMEl3I5VUF7Oq9UMNXRs6pD+rAffPbyUELRzjnAONxms6Y
         vIdd81idxsPq8/uYxhtFbXX8U+zL1J93InxvOJKvvQef4iN5mdRKwH8GEHjqOC+aSsJZ
         U7Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397064; x=1797001864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=zoE6OLCxBFLKqvma2Mub13hCIfJDmC0NCjKo1fMvxOvbMbU8VcPgG8enUs8FV/ZIJQ
         zJe6epL+3wg5EhnhcA+qtLGXLjskcRSOIrbXxOoP30XRjamoxjbcJWZ2ZzYhdbe1pEYH
         CkD3qCscLRvygJKqyoX/44f//HT3Twy7guTXFK+wtiw9evhdiWJvBmE8ie0hRFJUR3jd
         WULEMroff44b6yxw2hYlDGOmDlt7bi9l0L4rxxXUDuCoibPZvWSAQXxgttDGWkBvAuX0
         J+fEhst4+GtM0e1yZDopvDDH9uW1/+ISeD5FQsLAKyiVG2r88AshhnGxFbmPNYxnztz0
         1K4Q==
X-Gm-Message-State: APuU4Z90+kPLJXFGM+mBo9+Irp/USdo9sfMqfaIpwShejxDffAzj/+rc
	WTEGTD40dH3V5SPJ7Yp37lDPdu46rBCI/vKZmmk6+2qV+BaSo1K7brmoLCAXE42M
X-Gm-Gg: AZFdTZd20hrqcT85Mk48H5yc6uR8fIzaq3DN8BlEGshhwZ4FisrjHhvS2rzNmhxiC/+
	rtjMbxeI4CFm/5CE2GiQrg8RF8bm2AwAZLJutNfMgH1tFJpT2cfJVM7EAWfDiPN6siJMIDHBkeF
	0A3iMAx6XKlBEPzw2nypzQnLz80JPb+LAAN8tQcusth4Ng0VVpz55Z6LHRpCAMkVtzGPO1eT5uL
	dZZM1lpYDhn3II3WsWL7EDWNfCeWP+52G51jBph9zAOd47ekLJHI7XEtp006c1x3n+UIndFHqAi
	fUIWqz+jteLnCxFpH2Dm2y/18EUDc+aOJAyMxzDedg/aR308WMmHEHICGY3vreAMtbMU1gWo5lk
	tyjD1uGXAg/c4O9rBkwgUiTcWjzfnjkZP27Uj+h9XtKRcGMro/c5or2wRHuAj/HbrNli/Pq+g9S
	4K/CeYiqMwToBwjPzW/XmNMi+fFLz3fCemJxpieNbRnFsO63gRPWENHHpx5MrAK/OcdWYlqg4c1
	Va1OthE+Gl2mrdqgx86sROrwd+y1qkuc+Cy7Cvd+VIwGzBGZhezYsHuDIAAosCqG0d29wjEatUr
	VWIynE4BVXz3J4/okBXpLJPYpxC7
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr159667366b.2.1796397063599;
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm55002666b.87.2026.12.04.07.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 5/6] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:51 +0100
Message-ID: <20261204151052.393800-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_224718_3E2C63AC 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420..3d957de74 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,6 +25,7 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
           - const: brcm,bcm47622
           - const: brcm,bcmbca
-- 
2.56.1


