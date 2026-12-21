Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FF2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKEcswiH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2ckWzhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=; b=BKEcswiHWfNzH1
	yFhIFKD6g4tx6pA5Qr/0sHdlKc6TPMKfMA7k+RL9RMxvEOwq9zguxGQjR0Zg7c1CFukZiS2n4dGNt
	Hma05+A1yJOeJIpjVySH6nE0FpkBCHv7kRbdIyGhfs+wpd44k4C5pS0juRY8V8U9u19JmWUVDRSuM
	ZII1yVBr7EPL4Lbg1kdGlC3HJqR6PmhCpkELdsXoR+BkiiZkeg3kmPGEu1i5ujW2zYXn8w+4d+4aD
	o+0ZdeIme+tgkSvgXdYisowZNYX2hBrERjtcn8S2pK3sqPtyeQ3YsgYov4FX4s189cAT10dNkgxgt
	Hc+XdfqiLlu5EHeXihew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXS-000000070Yj-1aKx;
	Mon, 21 Dec 2026 00:46:06 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXQ-000000070YD-2ruy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:46:05 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2649251b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 16:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813964; x=1798418764; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=T2ckWzhYxX92BKtWBHhM/Rusiyuj4cT5NMdmgmGedz2FaKatqF3i+ZQv/zpEt6i8Ew
         7v6AcmowaU3dDVY9c+jGtR5zvDW66ZrG/vquVHyu1yTFkQNbqhMVnR+GlY7WrRShqeHx
         yD9alO0JlNOTQar9Ws4kfJWb7uvIu1LdMplKJOTkOJRAnZsRi4cqap+uMeRlHHEEdtL4
         ovkb/6GcHzSLI+FcDRzEfoO7ut9RTEV63Pi0IoAwu3w/Chd9kmZXwXt82Ad2Nat9TclX
         GXBBil8tWj5m4MXQyq4XJSQZa9g13Li01YVbFfkYhOrzDfsgWIQ/FQ86K7zWfaHZgqyh
         csXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813964; x=1798418764;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=0E5FetEuxGxsqL1IXuPNkIVGKWDeiAzvlsaWkF3WUOdM5SA40SEtKy/NduxPx9mJMz
         bCD4OIO52Nn3OY4sW9EAKSl69QMV2widl3GFKTUzBpnFSBQa1dXkQ0Ttz8BvmpeuePBC
         QTzKxZ+TL5axx/ksZvreojDRAHPo4YEHtDlUZk7AtQ0DW0fzaKeRt2YOn+kDAjXCKT3W
         uDNZAddb5wvIz7j68fUVf+UqiquB18rz7uLu146rIOdsA/N/w4pVfcHKEzTDpe09gKQG
         rhxqOokDwFqc8Vqtmd8M7tC5HswO9dbeVnxciR7dom6HOvOtQ1kdkj/dLH6yrqPFInZi
         mLzg==
X-Forwarded-Encrypted: i=1; AL+hErFw8GAiJMuQFeK7EOQhng+dpu4f7myJnAXwkIw8cUUgoSMR0QCi60FJge9JEF6V3aX7r+2skzZpTMbmUb6nJEOa@lists.infradead.org
X-Gm-Message-State: AB4q+uHAdGleVmlvGz+QG+ggyJfZhc5ZeK9dr5xozz7Jh5SBGJ3IHX5Z
	61QVs6Zsh3yMtlaIS5gt5aBieVaM+Ws1kVIjaJapqnOC4rizKV9x4IhF
X-Gm-Gg: AZFdTZcYGRSLBIktSZDtZDhlXuJnAdmoeXl/BrYvBXR9ginG09yRXRjVuIOm510qXcz
	MFGDMDJhQdyEQ/afMDFLCGRrxKEVZLzG2EIOhZzDEdUTVzP80mf4OwUR4XpnnzZoGk/hjyYbcVU
	qVASa0kzOdi9BXZmlUuNZee/xiYfWXtfab81WTeqOrPsDJSXjUIdROjDrGSsCxldG6419wp7qda
	boJahkNE+Z7Y9orttnlDhzUUnQg6zEdDVEYvc+w83Dh6lqNi/lGleie0wj2zkzRwIpHkwD1M+AZ
	jp47tYWO5TpSsB0jZzKA5GB84fzzHRShZdEq+LXJu5p/uG2S5aQogNcJ7CliqatDi7WG/bpo/uO
	aaqaQ9YR+vxkcpjvJY8Dp/+V2gRvZi45Clu0ijN6ZMeubMH8/eaKX6zsDDeND/WGyYiOZ3+01Pg
	cEos9Ur1d2iondrsvBGE2AHFNiUbG2Z1By8X3p8U0NY5vKuyGMt5GKUt3BeRI03qg6cekXlwXQ5
	d85kg1XIlBAs22RQlDlhdfTv345cp+iGFCHYUMMiTsbD2CYu5Fkhf4hNXZae68Cb1tKWJVh5y8U
	lDUs9rWLDT6bnLMOMwj7Xgxe0I/8UBjHamlQtpzSdg==
X-Received: by 2002:a05:6a00:1701:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f246de0a20mr3956632b3a.51.1797813963761;
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
Date: Mon, 21 Dec 2026 08:45:31 +0800
Message-ID: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_164604_732913_C7FAA68D 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
Technology Co., Ltd. Another English name is Shenzhen Zero One
Electronic Technology Co., Ltd. Add its vendor prefix so that board
compatible strings can use it.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..f1d53eaf9f 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1887,6 +1887,8 @@ patternProperties:
     description: VXT Ltd
   "^wacom,.*":
     description: Wacom
+  "^walnutpi,.*":
+    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
   "^wanchanglong,.*":
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
-- 
2.56.1


