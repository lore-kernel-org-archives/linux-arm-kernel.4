Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6994606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uoZ/9QfB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7VKeQyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=; b=uoZ/9QfBatnfRa
	6bkeuDckYnkK4bM2MiSCvUSpXD2VKXG+MCFtGy5rqtrBy0NMOpeEOnJgwdd640xkS2Xli7mGayGJH
	kAOrFWXHnPUkQ53N6PFQ5pPbjNmwYFQNmemw7J3WaCIfiHFOdp1kNH/+B/NGcARnBa6GTVSxVJ4cZ
	DZOCvIMoi2eKVMdbVv8hCnJx9axCMJ70TXTOgF3Ek2PkhF56g/l81cpS6RTUCQFSiKS7tgRATaMeD
	+6QiveKo1+SPtEkgyEp86X0LhEUrCljOPOKar83Mj0O2R9ePNTKqQGnrOSNc1+rKW4ws4F1KdISH3
	2gD+hmn5LiNREd+TR/lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CL-00000003CFq-189O;
	Sun, 06 Dec 2026 03:46:01 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CI-00000003CEk-3vK9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:46:00 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so300574c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 19:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528758; x=1797133558; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=N7VKeQyZ7gJ93+0d3LBRaehov4dAuc+SX2gaKZ+3byUQk2wJHqxHb960H/mna8d/Do
         umDcSFR1bsx7H/+uCeGGdgzXlzkKrmn3Iu5815maI01IidkWr0QfDpd1SielR1cWy89E
         QXMed7/N3SuAY1x20t2yvg+dGQQK7+p0n8bJ6mgtCHYK5RV9pj5/YLioYoq7bFI0esVe
         N5tkNKi6XneHzsuwFZbm9gY+z2BRHtFV2LJiOjr5eYuIoyh8uxlrMbGYr+3pHl3+nV0N
         mbpYRgsClA+axJnJwwISOvUXJMFmupotbO/74NAiM6Ub345M/8qbFH2Xa98+SE0mXuFX
         +sSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528758; x=1797133558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=qcAm4O/fpLDAMUIegpnXANa1HYrTYQV8S0jq3ARJ9MAxAB8Xj793ZC9D/EZE9ZJlVE
         RQMDpn6It2o+CfCxNRGF1Jd+U8dl3fyKyVTfqr2Bh2w5RN8tSgXEdsrh3YgcZ47nnSiR
         D/8N4x5ysKpPVbvoEufbYQwat+yYcKVyX0BprRcjyZKwVwzkpjkfvs6pOW/UgStL5Qgj
         U19mHO/MG6Xpm2wXl/7GgZ28Es8N6s2J0PHRj5XC3u+kCa8f+9h//DMYTgC/TsoCKSdU
         d0zpJ3GTySCq3TGKU/gFI9vVAjMOL99sNOg6NnokcXbcImrBgl3G0wBAqWK4A/fU/OUx
         63kQ==
X-Forwarded-Encrypted: i=1; AL+hErG98Q3nhBR/xH8VMTWL0Q6qxjcT1pwQZE6/Mbf7nllVOkTu8ip8nE7LMlREMeFfiCoOmEkofL9B6le8wBN8wrcs@lists.infradead.org
X-Gm-Message-State: APuU4Z+vqHvtzW+ngc6oMySmbkSZHTaKeblNtyPLwuXkEK3ydIQViLdI
	vNBcyHE54jF4AiK26vxOwyOLKES63Zp/Z8aEqEin/74BXFOA7ARvarrJ
X-Gm-Gg: AZFdTZfGohr61XWFso/5ss20urhohFTFujkch+T1GbTN4Qalln2G72UiWDmrH9vTZB5
	1kgrYScn/bT+PkTBOAN81qMWyVlimbJPeaBNUY+aMVJajLgOGVjpgzdIMm9D/9C+BC/qE4enwUa
	VW/9F8TyQXzuJye08loysKrZLq8KDc+lSrcXzxRTEfLbgUG7bxgUM2P9eGkjHQ0/V3LRuLevL+b
	imAIeZ+Adi/LsUNA33Ylvinc70AwyMfNnXVjayQRBeQTxZoMKq5Ro1+sJcNferbIig6j4HBtvTF
	mdykugIqqCNNUE50FarwMtRniIDhXUn3A9uyXn8GOX9Vv0aUhOU5hEzCOc4vgdLrpBzhIQAi7gA
	4u9Ls3ZvGtXCphnpuLKYII1JmY5BvCaz6uKAq5FI7tAAfPAja6hLCjSn/gV64Mobwx+gQDwtIKw
	tukqJGx9iGqN+D+AMhS1BSyxJQEfZdhZmbA0CT/4br9stWpXGk9qtXYxGMpDpFbErNdX+uRK+co
	ODcjjpruE+auH1XWq6e/tHM8h+C6efavwLJuR4L76A9BlyuoB3ApcJJNJ9bG5h9VbGAS/ixHbE3
	NuI0SeSVJeid7FjdQavAo49Vou5xXbfM0rvcdE0=
X-Received: by 2002:a05:701b:420b:20b0:1b2:5ecf:9bd1 with SMTP id a92af1059eb24-1b5ced721e3mr8730954c88.7.1796528757849;
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sun,  6 Dec 2026 11:45:43 +0800
Message-ID: <20261206034545.183825-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194558_989791_3B2EF989 
X-CRM114-Status: UNSURE (   8.30  )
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

