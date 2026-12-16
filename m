Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB066606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iX/zKJ/Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL2zYZ6v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=; b=iX/zKJ/QG4h7Zl
	p2AAGEGNFnP6QLwVuoeMPcaR6IkvqhtyCsDanDB7vO/2fdh4PUsoeWko4uTISKELlipoR+LL52h1M
	qMxWtuMU9OeS2+8HJV03C9QKZqAN6759H2/bu/ZCEp9FhOHegePGvIB1HLuADoMD1Zngom0nOz56N
	CPMQEupe8sNFbNkIYNK1uyqdxEoZ5KoHKQ4RxrqK+H/1W+olamjcRL2QmGMPUie2bULWix2sx/zkl
	92R88Q1+zGeLgAn6EHpw0kmD6HABGxeHWqKsUJgmEztdDmRHv0remUE+Hw7bCHnzKZ41ynqDIX9Yu
	1ujixeKn/m4fSg/y5wAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswX-0000000Eebo-1V1x;
	Wed, 16 Dec 2026 17:37:33 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswQ-0000000EeXm-2fto
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:28 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38a456f1491so6175244eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442646; x=1798047446; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=oL2zYZ6vh28aDxPN8K5bldgPK2nmwaWPA7RJvfmp6Nx6Gc7/kBAWIQZ7gmfxyhQLkS
         oXQ2LwNjf0y42lfMjMGQ1lAyq8ce3x8r3GX+3zVhgZj3B9PD+k5eO489dTxtfqS001j3
         Qr2DD4yZzpGE8zhp8EyQBLFH4w1Ac0e73FXrdS1zrUV+TvZ1WoVJHGy3tzdHO63/aXjf
         HRs56nXqWKoUEUJZl4Rj+AHWjqwLcmICJXwmoqfgSAimzmUrCZYfgId6Ssw/TrO3rAG6
         kvoGFQCp/oJop1iZ0+34ehDaVQljTM+gJHjfDoZJStlXeD1Rct8ZrrQlRVFGfn5c3uXS
         38zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442646; x=1798047446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=VyWdbmmrR78FDWPyZRbaWZYTAD3IXvddxO8SUpB9u7HNRPWV4mg19SZgJ1nJOzsH0o
         surAzrmPJKrHESgDaDTN7U/mlw5F3pSuMgD0h6mdKSwZD1Il/jrQATMmMiGN9ht3mPDS
         gKX7n0SzNny2lZ9UD0tqS7Ik79WoSnfeTIHR1N5GcgMeN8uT6zxVN2s4ABrHWfmun/zS
         6h+RjG4cxu4+P/zifY0a+5N3JGdjjMKSLzZGzfXQHGit+a3mE3L/ABNvxkuEXdDRInpr
         jdSTTIYZckDBEX8YGSrNncJVFQRC1o7c1VzUiRENn8lfDp+jMgMVOAcQG48CO9G8PbUi
         CX3A==
X-Forwarded-Encrypted: i=1; AL+hErGNZskhRhwDz1LgvKmewXIykX/1Bho1Z+A23/B27+RYS7/UcDGTRU4vvUjL538NEEgX9tZ8GjJEK+U7gu6ivnRL@lists.infradead.org
X-Gm-Message-State: AB4q+uEGSX8/ek6prcfHaAVnzuOTwLxHwoxlEku0nukDmWod+whDcFbr
	leNKEcwYJrS55cVRFfSCipvcwbL98EMC9xDMi05CtRYK24CjH7OCJ6HR
X-Gm-Gg: AZFdTZdqwi2ljoWRFlfjq0Csk/o5GHt80uV9sB4CqX09qQNIQ4UPP0h8dsdUXkQkkiV
	IjPERKlicko1nNcdEJu4DJZjg7qio7J/C/VEfsBUzSLQ/1oWoYUK3y+OI6MM0naNy8foF/zbsFj
	24TibqEu0CJx3Br5E2DBC+NftgD2ZqQcM1M/tKv2LsXA/+gu8qxRRJRESGpVHPCPM0T1PSbs7au
	cGfqSjZGbW3/OK646Mfdk67HcFnbuOhaCPzItPufzDd/A3lBK4HN2gLWK7aYpRMGg2OsG10njCG
	FZXUqxfPIWahBtSKT5iYNWlrsxDjXJCejFazGpF2kzMFeZqi9WCf+AbGp1yrtv8BPbc5+Bl0f1C
	rd4ZUqieGbILt7xJ6yf3qFdsc0RnzDVRvMVrSD1lzYNR3MTjW755qUviUh3xz05C5rZBovU/ri1
	K5vR5jCVbhs9ZQS5qlpCSOgnZA7SHh0NmDQBxy+2Kf2b40eYtWGjxNt+kWwTD9IJIKDNz/Bk/7S
	lBTJeTVS1t5A8hT5WkUSYmOyG56V2F+dIKaiTT1DpbZxqJulAiZsq7OopRV+oZN3Ai5AG4YBQ4c
	LmHmCsYql+dr+Weczstm+nqtzwhD4KYqWS0rJdTC4Lk3U7Z78c6GyPcyZ/M3A+Ywdis2lYDWbQH
	MK0LkMa5F35VWCjaf3mB0i50YEq8X5A==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr5061692eec.14.1797442645539;
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:19 +0900
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1671;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=l9m2SZ51l3NHQsS/adFjGyo2tS6FZ+paO6Ecl24boiM=;
 b=dw8+EcgsJ70PstIYDkV0NWYIOPSjzbXbD4l5UhhPDi+x7CFAvvZksvQbV9RiM0owufaNX4MSa
 2/amEuD5HX+BMvqwzd4hB4EUqZtrljZX5faZo0a2nbRHp4Jp379J785
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093726_784641_B854A1F5 
X-CRM114-Status: GOOD (  14.79  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The table in the description lists the groups wm_aice1 and wm_aice2, and
the driver registers them under these names. The schema however only
allows wm_aice1_1 and wm_aice1_2, which do not exist.

Use the names from the table. The old names never worked, because the
driver cannot find a group with such a name, and no devicetree in the
kernel uses them.

The driver's function list also contains the same wrong names. That is
fixed by a separate patch in this series, so these groups cannot be
used until both changes are applied.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index 74d52a741..eddbd73f1 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -176,7 +176,7 @@ patternProperties:
             then:
               properties:
                 groups:
-                  enum: [wa_aice1, wa_aice2, wm_aice1_1, wa_aice3, wm_aice1_2]
+                  enum: [wa_aice1, wa_aice2, wm_aice1, wa_aice3, wm_aice2]
           - if:
               properties:
                 function:

-- 
2.53.0


