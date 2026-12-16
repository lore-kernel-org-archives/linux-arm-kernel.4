Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE52606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNaQdyPF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJGTAetg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=; b=QNaQdyPFYL9BneiLsyzYMb26+b
	IIn7vLgYx4BFr6VuPlImTB7/wqfJM3V28+9+uQIRmXXaMtPAOA1oIGLvb4XBHYDk4zBTaS1ODBUuR
	ucqiptQBt0vmjutIUBNr3cEYMCvPFqpIKIe04C3h+dOjfMz+pf6D5Byh810u1BfwVXSHvg66OwK/a
	mVBYc4rZWH5O5kGEIxukdjJEWwrELWD3dQNuT+CRLsRPJRW7Arc6mSTYp4hY4iIVzr+y5Zhb55QmU
	nxUwgECDkoOGLkpk4lc6bmJfUaNbXuiX9tiYnTx1bgl+UTHE5jBZaMQR8Umcr6RKhAzUxli+4U5kN
	MMlR+ktg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswQ-0000000EeXn-439R;
	Wed, 16 Dec 2026 17:37:27 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswO-0000000EeX3-2IP4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:25 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b546061d58so5233446c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=CJGTAetgCkx19RLnSWwxqZ6nDqYwG8/2r+HUzZ1ynJrNESmHufbAY4YlCFH07PnDWH
         /NUSZVv8ZowgX3GLkrNJ9bZWPz/6HIYseNk2VdFA1W/aqvaGNesvfZVm3Y/687IXR7H3
         76BOoCJQL/lVmv1HVAIHiO3BAUDfaeGp3FamwD+0Wg/H9eYtmD6yXdGKJU43Esz8Msie
         BG6AJdn7VzhtggnxvqyCw8iXditxAQuiVVAwZmpHe6y8zNY5M3HGcActrIDZIQUxZq91
         W2De3AhDIAgDxiFmMjhH+KAdicwHZNV34gO5CmbndbtNsrUJW0ixZyljSGk/yqCYbxL+
         mJpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=md1abTzN1ZQQTXM/NUyi71paogonghZGjR/68lFIJP88LnjN41pTBM+d6pgkrNZWZX
         Fp5dBkVLCP/InEOxKIxyHuqNXQs5pgf/NjUXnTyZkcXSFESQPPnVRmpvf9IjvmXA8HfF
         a07tTOQ9UvTgMzZukV+vb5/wfAJnFPC/N9wq4h2ewQjD3FfTbBp7x2Y8RfSFiS2xU5D+
         6UJJHqR3CSJgr95qWE+IQgLEszFaDOO1hW9BgMUo8r0weevu/u78i5EKhIlsv+PUqf0e
         s12WSjKfHvRM8vWpBW4COFvNbonopoeX2KJuL9o2G9ZJ5D8MC0x5szLLRJAhopLj7SEM
         BwFw==
X-Forwarded-Encrypted: i=1; AL+hErGvd8TmjDWEp9ybOgILDLyLzXRsW5m1xc0fXs0x3iQB2gqEGU/phnkXGugCLG3gCMM54O3Y1cVpgrrF1i2oaoR6@lists.infradead.org
X-Gm-Message-State: AB4q+uHwUJQ+IGH8AlFYp4Kqip1mrxzq9y4PIUJzlMZN5r77x0E+1u4j
	/zPwTzRxkgGnYaxCJb+EqKZOfn1cT65YWoGg9KL/iVJGySakE2VID7Yq
X-Gm-Gg: AZFdTZfam2ICiga/rmR/Vhg8KJp4fckWfHR+5m5/AFcteA482Gc7GSfMLWIHO5psUU+
	WSiP6F+Zp/4Pt7alGcdLhQNZNOBHm0Bg+xOwivyAj9Z3PzRZ9CLy7ZfFPyTqsVuANleqT8GddAT
	bvwV/ceF4UZDJGQNb0DmdDQiISEEeFK6H1zsFfS5lI9nIA5OC7Vjb02+aMbwz9/zW88NR831Hri
	pkMZLqi3K4C8BUDlfc0NDJklD5buAU0KHPSlqh1aRlPbHvel0nOsamYEQ0Kypx69/GBeV3YgQQL
	1JstuaeJtSC7qVZQ1OczOV/RgbU2uzaCi4TpFdgYU0x+r9YvePnrcBHe/yz04IQ402mOFaS4iLa
	3WKBwsjZTURD6q6kbcfb4nHUY/ajd6AzN4p2Jpzolk8q5Gar4tHse/nIS2idmVd+6T7/vAoDtKQ
	vAjCUi3IG9++pcikBfLi9Rd0yIJHROnyU1OcT5hOqL5xqhRNPu7eJZADoBTUl430KurcXQD5b1J
	HYOjhZfj5Wg0RSVtefUl5WobnsPlWdP8Ldc+0UK/STMB0C4ghSsnEvZkg89E3AQMnbbsXsQWEWD
	J+x1ne+hHRJdrM0ny2yTL7tPbu7rsTtfCr1Jd7NXbWVmhqevHSJw2XBr/XjzQPAs2qHDSH+qaA+
	DysMpJjos5cLgiViL4H7WoEOmAZMDVg==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093724_592828_5C14A44D 
X-CRM114-Status: UNSURE (   9.72  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


