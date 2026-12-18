Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D9606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6HN9ESA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z7sgmek5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=; b=I6HN9ESAAUHGr26HMqgrh3N3WW
	0PEDkRnnduXJbp/8PVNdpWhMAeccQ1VxHhsov659V7MMH0b+Kdl+LDzrX4ALz3QqlThta12a20mT/
	FvtI1bAS7wqkcAPlFkbsf2cJ8coazwpmYYvO9BkWVJYA3VKulvMVz/OgaFdrxv7jBwiIDxLKPJ1Ey
	Ywe8DU++aaCbInBllButbBxE9y3ovxyP4BgVAGuMsQ11MseuUUCoOxe6mjqynHyaw1d/VwBRpD1aH
	kNZlWlHD06+wPPnDEGlphgODuNJ8sDvHBWbIo96YLGxGu+QAkFeB6hEgAWC3/erIFOCby+dhCcKql
	WMp5qOew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4d-00000003Iw1-0l5w;
	Fri, 18 Dec 2026 17:48:55 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4Z-00000003Iv0-0UU5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:48:53 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so999248b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=Z7sgmek5JcvV5bW0/ibPnoMS1gp2HphuCZ4Ljkl9OUT1Z+ihkzWk89m7d0bRbF14Tq
         yc/uTfKVu4242z0PlW4MgZDSek6lcKHjHTd4C22FmEK6zVlz1uz5oumuvyZoZqN6mGXr
         aVjCGAglxXVb9bsYfRn024vlElwBQvEqsEgwp+UVahCuZCzLeOlfsV4xdCckK6JbpF7/
         20OiVlg5K1zivVebcBOgmJXiBmzMkztJr3yDjSsgjj7rztfuDxTg/wPoZeFw4qxH9f2k
         U7mEu/zhcrYKP1BXgxKN6zUOHW+TkXlBCBXmIhi/zqnenXbIP7Uojt9T1Em4XGuqOmEb
         IW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=aHO8FuPsc1tIGBo4fvTmwE/iYfuxPywFS6JvF1vIN3iZW0wyXgB5QPRFA6dAn29TPQ
         mGZw0iKdOrSuSsTJUf/EE2CkKCi/mqZQQqQ7EycXO1RJdCdiwA4lnWwT8pB6N5tyROnP
         z+3LIFxJe6b8GXn144omXD9iRGAGHoKl5IEmIsnXbrTbCOjcePFIqwGXrvWTeNKVcqBO
         uKpnyfXF/KGCmWA/8cJdqClncK/KPAk4ECtCPhgO1uAryD+ZY9pnyJ3gHN/OhOVm+sT2
         nPAoGGqsUu19JMvGUxj1PPlOaEMdK7/0E4+lb3qqEPmgFTRFGmlm13QFAdk9gw1QcuuR
         ZZLw==
X-Forwarded-Encrypted: i=1; AL+hErFsUHe8ws+PGkMOF7nbCYE26o/DtSc9pj74+FyO6rx88E0PGONEuCltbry/ZuhwKQOZwfFugPPZme6aLeHl026f@lists.infradead.org
X-Gm-Message-State: AB4q+uFu5o4PYX3cV/j2kEIFYj5dBJlYZZ1UZkgqFOk5F5zaQQeUAunW
	/QaMp3A6nezN2qq0CXpgTKyjZg9W3fphYK9LgDpVfxp/nYeY/Xd1B7W/y/S/nYdwRJ0=
X-Gm-Gg: AZFdTZftivTskT9CW+VHTxd0i3sG4+eyvn0mcd8hR8fjkmY6Wfpoq76p2JVLBfNc+wL
	RnShNPdtp83SRWMQ6Wq/Uqd+wMEkoso2hbK09IQDePXaPOhnkUCcZC/8I4n6bOXVHf2pWztALBZ
	bLjFTNq1y6MT/B2bQZReBNB03iwEEA5a+CClUEmUibFZdy3X4Gg42I5WJHuGPVm5pbk6rtL4pBl
	+Zkei08PhUlNqWHMwwFXra6GbZ+tCoKuGyMYCWm6jrJbftZFT18RY6vVeuoa6pBbdcZJpWUdrSS
	/1Le/ULOVxM2GJl9JRFNrHiE70X3M2U7ihJwVVKSqqJijMEjuU0nx0vmWvc0AfcFPFJRmDIGUCj
	Lkv0s+SQmiSVSB32D5vOFLIF5ZJqZ/y6/8Igy4WLaUEIAwsHQQr4PISrNRYbADnHSb01PxK3lAT
	OakjsftHkl9VzGQ25IZiCU8/sS1FW/r6exxhV1WIX5fkHMQRsP52e8ZmPrmmEQtZ4SlDSXyxsIH
	nXa2yQ4FGiQw+CWFBOHdOhM3zXMfKh/P3svoGK71U0j9CpXTFALwHH+v+NVZfrmd/hnUea1qRTq
	yIHpjsOJjwVwP2gedyKPi6DSpYcz8uehhSdKpIsrL9BXNCxZ
X-Received: by 2002:a05:6a00:b8f:b0:8e2:89a4:d2f1 with SMTP id d2e1a72fcca58-8f22c5a86b5mr2317688b3a.60.1797616129543;
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef7a1b61f2sm11527735b3a.40.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Subject: [PATCH 0/2] MAINTAINERS: OMAP2+ tree and AM33xx/AM43xx PM drivers
Date: Fri, 18 Dec 2026 09:48:39 -0800
Message-Id: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPdxJWsC/y2NwQ7CIBBEf6XZs2sKNpb0V0wPgIuuCVCBNk2a/
 rtoPczhJTNvNsiUmDIMzQaJFs4cQwVxasA+dXgQ8r0yyFZehRQKo9cTes2h1FDKqFzbXzpyymg
 HdTYlcrz+lLfx4DybF9ny9fwbid5z/SpHDYzOhDZ6z2Volv7cYbICxn3/AEpzv8KgAAAA
X-Change-ID: 20261218-omap-maintainers-8f0734ef8baf
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=769; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=vI/jrNse1NLL3CNFL87XSxq8SZS/JgoiOTUX94OfxMM=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAQ1c0nTIqaQEb0H3PB0nvFZiwWhVEXUisJ
 xIJu3hORW+JAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZZ5FD/9ePWDFWCttRFZms3DxYn68Z3F4pVETZkd97ndrLClyFJvxFaVKu+IHK7EZfC7pLlwtyiH
 pIkU5Q/qyVKYjhJyCZRZu0KBPKQQBVYFxFGLlCn+phv4IjhbLV9ISvkN4mbqF5Ynazo8q6GKbkP
 wDwFDppE3M4vzHlfDCaa1+pT1yWw8fG2MggIJlqfXcV3kla+IsuR+MsbVr3g6c0f8BPTbYBBC9Z
 QbjuwCWJRoG8CukAMh8nWQ68MNwND3aRGEB7nhq/X3ePVZuP2nFHSjmqC+iidl5Hy9CkHVl9MjL
 24iYYUTW5lILJJrzRvBp2wVvKp7k0vYfHHxpZBrO8EyWEYuwMKV9ZkX09yEcUJ2RbiivCz+xs48
 JjF2KrWdsDRBqCCV07OBXeSLTtU0SKiOVO1DmmZCJ53g1R/YoUNA4N0y9tfhNRTXjDiLh3gV1Wm
 Em1f/qLSCqz7JDGkE458Na0Jb1oUIk/G5Nj+oE195Cvviz2onnFjhzVkq+lSx5l0BhqWKBZBqSv
 3hlDRzxqUmRYHxyE/Q+VwqlhyQ6KV+NzVYXglClIAa75xjo7Qw2o6rsq0do9AO1nOx+B0rPJLzQ
 B8mDQSDlK1rMMqpmtUmdDe887qLscgUb1bUn5TzPF2+0CiXmZ0z98uQIsB+gKSN3+B4hJ8YkwzG
 s/43yr9oi4q3jMw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_094851_166710_2CBB7D46 
X-CRM114-Status: UNSURE (   8.58  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two updates to the OMAP2+ SUPPORT entry: point it at the tree where
OMAP2+ patches are now queued since I took over from Tony, and add the
AM335x/AM437x suspend drivers under drivers/soc/ti (pm33xx,
wkup_m3_ipc), which until now only the drivers/soc/ti/* wildcard
covered.  Nishanth agreed to the second one:
https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent

---
Kevin Hilman (TI) (2):
      MAINTAINERS: update the OMAP2+ git tree
      MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+

 MAINTAINERS | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261218-omap-maintainers-8f0734ef8baf

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>


