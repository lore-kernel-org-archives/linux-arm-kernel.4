Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73956606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Ocmg3PS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kthbxeH5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=; b=3Ocmg3PSQtLXlb0W/jUH5K+u1K
	7RnMBvOH2z8RYCBkEeJM5TTDphDWZk6MCb9HLWkZW1Xth309J3ENNEC3IaTTEt8vPjL5vEYe6eiNt
	uqY1iWjfn6yOfv9y0fV5rZycH0rl4OKlL78C0lfaNZnuM7svLMBwBRzbAYCeI+UFFutEeynC0zkzp
	zA9hsN2/Dq5NZUR5vZkXm3RI3AvsZARV1Nbk+Cs3FBsM1UlrENK3meq2vfFdIZ9TJ5YlMN3TM9eR6
	s5f3y4k+dIN9zqFccaHaZFm1P8pbgHdFfIJcLvHqt1+VpS8jk7LZRkYB4WuuL7+j6qivJ9XK8+t4D
	wXbtgoFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfV-00000003tRv-1aE5;
	Tue, 29 Dec 2026 11:47:05 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfR-00000003tP7-2iHt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:03 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f151f8c807so3342973f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544820; x=1799149620; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=kthbxeH5VaG5cE5dcTw9MMhzsLI+oCMsTnxMQvOAN9ZY6sQNNme6uORt/YsRnguGKP
         615o0lSAB5hM/Mo8LN8vcgykAo800EM+eV/Ir/SV3NHciy5dDoZSeIdKv/j3hhEdpdfR
         5ztKj/+nfY1zRE+PJyYmqMHXx8BpEmCke3Ql5vn+OC2jCOXdbtveNj0GS6pNx4mKAFp/
         s/faay/5zy6otUbSK9lDjRCg+XMoUrdLxLQV0yL+YdK6rnRMZE3NbVs13O/AOlYtVT9c
         tJE2/bfa90UN2K6PEOyc6vqfLOjjjgYUeAPG4NMLBY1rHXc6tpkelAhkNdCdiB6vy7c3
         +MQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544820; x=1799149620;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=P+lkmMBPaBC6duFdO03rjAsq8zCYn47M/f8TvFMcAGFa9NM6XNZl5d6SQb9HwGsq47
         28s1fs+Phv7n03eBEDKvpKrPDepfLhl1JWlKa5t1pLA1dSwRhRB8MOfsRPpXr24+nswe
         mlFrBZ3eqqspVDV7t3HZCDfvHm4+LnYsff4oGoYObFr0WbbRc9jqffDgXRDYZCT+KPXq
         1KTdzNXoNIJoGtHPJMBQCtOkgwt5nvzBRJjj6QkYVYr2aGuSmBdEZV+Vtn4NJAKsoufR
         WnEOwlShLSE1ibI0Sc5TTm8NY4gKVQmlC2Hy8w1SOXpDxxJKgcR8KKovkt0yqvo+ONqq
         aCdw==
X-Forwarded-Encrypted: i=1; AL+hErFDxKDBip4HyMOrJrNJtO/F6f7i7iJZO/Y1pYFACEFmNqIy8MNAsJNVepZQszooVel0FjZw05A61xHNzp2nepyU@lists.infradead.org
X-Gm-Message-State: AB4q+uEA3fezD67kutdFa/ju0QBxYeSOAdPjSkpWnKc4byBqz8zF21nr
	AIL/h3v0n4VDe6PsXWpFVqOoWW39FNTRGK+mcFu24IpYLuSjwpeajZyQX/daG2l7iU0=
X-Gm-Gg: AZFdTZcVHu5FM/RphZXhmv1QFxwvXuC+4f1SIP13w+gNwe3GDRiskWHyZOTtseHsxtP
	oR/tz/3XAijxKuNX2DtoWb44/4AEp12ozKs8BmoWlYxw1kuc/OlKy8dGwd8ak8/F/1QeusQEs8r
	QoKThIdyka4khpO48SE3gxdCV3BDh0u/hiXN8dRy6vLOTAWtJCe+pbdUxgaoXUHXFIyoXFIB7rF
	6B689RqpefQcOyM5myAtsrudR/Cx+3e5wuTDv4Na3YQiHgTpOIRB52f0Ti86hjyhqruSa9ptJG5
	Z+OiY6mT/gA6QBhtFMFWQWO8vvzKHek2aanfRaQpJ/Cot/eFXnyShZqL0hDWSLV9viGw+aWijZ3
	mNCwXlWdrPCX7uXomamczxHpRv8jwFepCs8qJzxXmO3FR5tkLRjqb6zTKFy+HdT7xK3CJyJd5e5
	nYfjiguxrBKEYUkjp3zz4rnSqKghDzzH48PeLdNH17upA9TEKAuKu2jZLTJyr4zm2DKXAKTGWOI
	Xli15m+LDfsDyr5vCnNcgoZyFnrR5bOBClsr5cZmqngxGwqeia7Fp9Wi8pprS59sVbyPdm12aYy
	2qxBTzkKg8zNGh6+qz9A+iNB/L5wKR6dGzboHk3hGYzuxc9HbuK8rrlU4rxWBzZ3PpJF0rkXII/
	+ciMhR/3qZ2gcKkQcCNADRmsrZlSdDWbFdLFFMIzk2aMcN5rO8f0fIeErvA==
X-Received: by 2002:a5d:59c1:0:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4f00e1e5a49mr33898765f8f.55.1798544819683;
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/4] Add Amlogic S7 TODDR and SPDIF output support
Date: Tue, 29 Dec 2026 12:46:48 +0100
Message-Id: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBA0avIrB0wUYz2KtJFTKbtFGokY4og3
 t2oy7f4fwOhyCTwKDaI9GfhMGWosgD3sdObkH026Eq3SqsO0yxLJPtDMWiT54BWgkNqnDdt3Zu
 q6yHHc6QXr9d4eN6WNH7JLecN9v0A9KISgXoAAAA=
X-Change-ID: 20261218-upstream-s7-audio-asoc-e4cd76397089
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034701_726291_F6AF25C4 
X-CRM114-Status: UNSURE (   9.03  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Amlogic S7 (S905Y5, S805X3) variants of the audio
capture FIFO (TODDR) and of the SPDIF output.

Both blocks moved fields compared to the SM1 and AXG ones: the TODDR
input select, and the SPDIF output channel mask and FRDDR select. With
the existing compatibles, S7 captures only from TDMIN A, its SPDIF
output is silent, and the SPDIF gain switch stalls playback.

---
Carlo Caione (4):
      ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
      ASoC: meson: axg-toddr: Add S7 support
      ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF output
      ASoC: meson: axg-spdifout: Add S7 support

 .../bindings/sound/amlogic,axg-fifo.yaml           |  2 +
 .../bindings/sound/amlogic,axg-spdifout.yaml       |  5 +-
 sound/soc/meson/axg-spdifout.c                     | 82 +++++++++++++++++++---
 sound/soc/meson/axg-toddr.c                        | 56 +++++++++++++++
 4 files changed, 135 insertions(+), 10 deletions(-)
---
base-commit: 1d4e200cbed2c6dfd0a2e1359cb5daeff34c9c64
change-id: 20261218-upstream-s7-audio-asoc-e4cd76397089

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


