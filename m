Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92CE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4JRk9Xk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfzGufLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=; b=g4JRk9Xk26mZk5PEGH5VL44CVH
	FLq3yt9lLmjh7P98VLuwlWEFt93kBMefYmdoT084FvRCf/fW7l1omAuUklmDI0LiT2sqZHZOgbEs7
	YenPNj3ucZgzwU40Fiyl1ViU0EPYYBZVMNZxHsBbXbgxowXfJTomR49GjkDyGH1MqBHyLto+AQl/J
	+sWWRIuCzPiVX+ZHPM5qGnWT0WDxjM83dgUnOYoILUUHUcVvjdhJPe2NrenXQAGgkGc15NwvXv6cK
	wqDem6sIRaUa1fAnYwCkDZu0cFEt9/rspdzJIjLgrsAAYRbBG5GRQVC69IUBZ6kmad8Neu8NjERxG
	IqBs9KhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5e-0000000Cvp7-3ebH;
	Wed, 23 Dec 2026 09:56:58 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5c-0000000Cvo4-0x1T
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:56:57 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so776602a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019815; x=1798624615; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=YfzGufLCd5Ort5kvhmJF+U8pfoqlXdLXyOZTdyVfXVQxIPkcUj5XiuIXduSn20YQbh
         6L6QwnMdqCrBrsRQnJfU2qNu6LoLC/C7ROm3H5A73rf3oylD1R4sKYjYm51nV+GD/2vd
         OogUmZwgGF39FNzCuAIBFdCKJK+JQKcaIiEiIsF5pVOrkLxZlGm/UA94kyXAgy8dcEpf
         ZFf6aF30J9A6Fzgpgk9pNCvRklxCoDXIEV5mY3nPc845PYy7db+9jvQBi4VTHTE2AiSm
         G88FFo2z4GMvZZw2F3CCFbvk60kClTOZ6bqaGwikg6kVC3DryvY2N0g9JZQzMeGvRorO
         uLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019815; x=1798624615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=PYw/vLNjRj42KlGU/ywVmURsZUGGhUHGb/DraWIp3pv25hoVpa7N8VOnXKyl8VCuE3
         IHNgOjfBSHjcORAxwTuU0Ug+RUIwWQS5qBiV1Fl7HCJhpUW09fO70uvNpXEE6RVcuxbr
         h7WySUJIkWW5vvhFZZKsG/+324EJqc7vAwcVKATsFYz0aGiL+mumAu49jcvYVQ/ekKz9
         Z0z+dtm+zMqrJXSMWDhUz/Z19EqIcBCTnC8TOe4AXnVPg1Nzk4y9OnZbxdRoqSXUlJir
         Wqaj/L2yGwrfXMY2JyI9hIFJ/HbpYelDsxIa9bi48JJWDzSVyA1tyIM4fXXSkjBv0Ns5
         NG4A==
X-Forwarded-Encrypted: i=1; AL+hErFI8Wg+h9GyXwYRoWflsCbI4+590UsdYmmvSyuLu78aE7U/e8N4R7x+QWwxQFENvc2WOtEn5b8Zqn1MZeJ5iJJt@lists.infradead.org
X-Gm-Message-State: AB4q+uETiK+mCr8TdvE8yI9DQUAichc3cp2w5m0FEqUFNyQqheC5CKy2
	T8tZ1THbGNmp9942RUjCGUhJlZ6109gz9AVIKYAQpxPuh8r23EfpO+LS
X-Gm-Gg: AZFdTZdZiLVLmPP/n0N7/cKNyGQUv5DPQHyF1llzUNo31QCaF7PKNlCUweloSGo/VYu
	PhbH58OqFw32yxM4Sof9gHbxjIeUevM2APnjWvGSbGO7GDVE5Cl2BJGwVya1GC7snCi7QvNERoq
	NEWvC7fXjz7Z+vrK522+bZYcdgczJ3X7DP0+FXJIc/J7n0C5E6GRQQiHjhuVy/l2JsTlnq06T+P
	/fApUPflyzMl0MTacrikln1F32v9o1477r1yTcf9LZKK7C74uQvVemlsLKH+d9I0TM1O335zO81
	XB0PNxLauWWaPsBITdSvuagLc3eG4CaSZJSqSArNJ6PE2ARAbMAW0oPz2PgDuKUGm0QtIkBSTJw
	teTrcRv3/mS8wJHlE3OqxvZiqz27fiCbNuftqN47QdqzOeSibQsM8LHQ2JpdrUMif0xl9dtpqRB
	98bih5PQhAvyAd3ImU42HVMUmJQ8TO76xcuTThrT35R7K70TvDG0/UBgwgl/z8FP1NiTqTL2L4f
	FZgYWlrMnt2LPjLTX2ZOX4GIWjm8qMlqJZNpYxoa91WecvDmq7aOpKfMJ97I8DwmRfc3PHgDhfV
	T475GJQzwPp7B2ki2temlIXGjX6d6ZRh6mWku1Y4mUtPOwsyi32FyH4Tq+xADu4=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4518964a91.30.1798019815030;
        Wed, 23 Dec 2026 01:56:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:54 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
Date: Wed, 23 Dec 2026 18:55:27 +0900
Message-ID: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015656_376046_E69E0AE0 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch series [1] added support for the MT7629 TOPRGU reset controller,
which made it incompatible with the mediatek,mt6589-wdt fallback
compatible string.
Additionally, it appears that the DTS patch [2] from that series was
not applied.

Following the same approach as [3], this series fixes the compatible
string in dt-bindings and dts, and adds `#reset-cells = <1>;` to dts.

[1] [PATCH 0/3] Add MT7629 TOPRGU reset support
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-0-c124bf9ac273@gmail.com/

[2] [PATCH 3/3] ARM: dts: mediatek: expose the MT7629 TOPRGU reset controller
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-3-c124bf9ac273@gmail.com/

[3] [PATCH 0/3] watchdog: mediatek: fix mt6797
https://lore.kernel.org/all/20261110-6797-wdt-v1-0-7f07755b6074@protonmail.com/

Akari Tsuyukusa (2):
  dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
  arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add
    reset-cells

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 arch/arm/boot/dts/mediatek/mt7629.dtsi                      | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1


