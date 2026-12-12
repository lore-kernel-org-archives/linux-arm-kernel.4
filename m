Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6050B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urCil5Jv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o86oZEOf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=; b=urCil5Jv5Ec1BPQ4tzUnKWPLDB
	hfvKr7i7xUSPoFEXlxFwI4Ru/9LeK6PTXnJ1lvliQfVOxiCqgFM7qQIY4oYk781Rz33DKIjOClLVl
	2Zv50BT1PZ9YH/XVkmq1FoEmKrMdh4I3ONNXVY//kNCLK4juADVx65pGpS3ejpe7h8UkgMmhqXerW
	9OkM+AlCnXxnCTPB+uwZaOV7yaAsijN8yoP/NFzOdWCwi/CAOraMDn3T/HPQPspjMiKf8AgUYX/T1
	QY5P+NVF+OS5PAUevd/HjmwjZwdcfjIBISFHZ/fUo/rWi60Qcv95HNWiRtPBtfF0sXqkp6bn0dYi3
	Vlr7y+wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEB9-00000002Qt5-1IPL;
	Sat, 12 Dec 2026 03:53:47 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEB7-00000002QsZ-2HNl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:53:46 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f47a86637fso8285395ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047624; x=1797652424; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=o86oZEOfJ6rhTpopqHJIgNgvl07LNsk1Q77BtvRHE9dkycoiSW8mp8WM09jGsKuz1k
         wXF8STEefg76bTRWrfaSiqxjmtEQWOCqd/RUJ1ZWXB+YBv8nkYPaVRfRd+g9l0PHqMzI
         qrSQas4Ow4MQTNNVYPKzNfVYI+lwAHI4owdvJQn0+1IGXMZ1kYiYyuhpOVA4yOVTO0bs
         7k3g7GEioROndJsauadUUcq8iIxdd8TLDI2UGJ0NB0gC8HtBdxFYNgtuJhzrkVrNKAQ0
         wJxxja+vYFWvXThKa6PyYcH35PXM/4J+meLoWf6/y8Abpn+fmT6o2dTOmU6jpdrUdkSG
         9EyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047624; x=1797652424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=p+cEwE27yOgk0iQabjm4ugBvtFS4CpQHNnxXsBQ8bZGrhjLx1aEduwUomthPtSkwgY
         +Z+3HdDf5akyUJ7ZOSg2NIgMwRq43CjzhvGpuMuYtjy7+RepC0OBzZCCMTvBbZBHV2uW
         idVMtQyDwbQ3OrZXsOaEIML7TyuzhvUYNInFH8MIgUSHzivuzVEI05/pDYNqWm3DjAJ2
         wVKMeco28/Z+/WEWIOVBUCHdIMQZiYo1ufRZ4F3m/nCMOFuYuDjw5An4MHkr2svqc/6l
         /S2uxgOMftewKoO5aCZ/8tuLdrTqD+iTXjYB/vA8LwxtChtxgrOFE0qUDazKEpDepQjN
         TovA==
X-Forwarded-Encrypted: i=1; AL+hErHIAiEgOyDOGucu1+BsvGOKGP4CeYMVsFDGqJK+bgwFsyhETcnf3okdxnuiB0fPVpnee6D48+flhVVLUiriJccf@lists.infradead.org
X-Gm-Message-State: AB4q+uEZ4PxaE6SkE0nWGSyBK82egMng4axlGpsSOIx+EVRbLLfrn33A
	o3JOKhQhs6dF/kXHsOxYW2lrI2Ud/zMXa8Mg+q2gFRSXtxXe0uGvk73L
X-Gm-Gg: AZFdTZfQZglcAROcyA0OlIkeAgYsSCls0fWvDUWC8JHwaCvSfLXOmFRLuF+ZUTtXEYl
	G+iawlTqCmB1m2Xhym47QeERoQXHFFJN95PA1Cw2Ta0U2621cgjdBKP9RGk1NBTTkLk3yOTWhiD
	gddTnPsuPFQUEUISCyOHc+TFmUyvZq12HCr9Sjha6VDvaHzdSmKnFw37qCRp5V5rcFgO+2xQwIL
	yh5Tku8inRapuJZF66DgoJGQtmgqZnFX87gwb5oNVD6g+S6p3ILXVo8dP5/VKW/2NDQVq7bZ9/z
	81ABhOfj00vukvCR09b/CL1fxAaW31Lzi+dqBiT6M4x7AMIiIUj+t+9KMSj5GYzrDoWqnHQHlXw
	RAzLvPEwc4D+d4ID9pYBUSxQXHjIL2DjPda2wkkt11q1xS9MGJALxVIyXglDJK1tNjmwAV4Hevf
	spymJSLe6+vFB0KvxqJm2LSkndNjpRNFiqlgyXMVKAmyF//ylYA5ToYxsJ6kGwXQV54UAlOyiuU
	XZLg/IWaAhptz6M3TSWo/e2iWf6bqMLSw4km2/GF18IdPG+XUZlNOhBHc3sbOytOA8RZkPRa5Kh
	C8KduibYcdPC47+3FOaelQZJEiY8SwOj1Sy8VRYvb4D+DTX2ZltquOmSbwqr8v0b
X-Received: by 2002:a17:903:1aab:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f49f5798a3mr4774935ad.17.1797047624153;
        Fri, 11 Dec 2026 19:53:44 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:43 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: [PATCH 0/4] media: exynos-gsc: fix selection handling and validation bugs
Date: Sat, 12 Dec 2026 12:53:19 +0900
Message-ID: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195345_617645_F7B5D4F6 
X-CRM114-Status: GOOD (  15.24  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

This series fixes three selection-related bugs and one buffer setup bug
in the Exynos GSC driver.

The most serious issue applies validated selection state to a different
frame than the one that was checked. As described in a separate Exynos
IOMMU RFC patch, this can allow the scaler to access memory past the
end of the destination buffer and trigger a SysMMU PAGE fault on
Exynos5422 systems.

The patches fix:

  - selection state being applied to a different frame than the one
    validated

  - G_SELECTION always returning -EINVAL for single-planar queues

  - S_SELECTION validating scaler ratios against the wrong frame,
    causing source crop limits to be checked against destination
    dimensions

  - S_SELECTION accepting and storing read-only targets

  - a vb2 WARN caused by REQBUFS before image dimensions are configured

Testing was performed on Exynos5422 using a 6.12.55-based kernel.
The 7.4-rc1 series has been build-tested.

  - a selection test program (5 cases): all passed
  - CAPTURE crop/compose compliance tests: passed
  - vb2 WARN from REQBUFS-before-S_FMT: no longer reproduced
  - IOMMU faults: 0
  - GStreamer conversion tests: unchanged (5/9 passed)

v4l2-compliance 1.22.1 results:

  - failures without streaming: 9/46
  - failures with streaming (-s): 10/55

Compared with the driver before this series (with only an earlier
local fix for the frame selection), this series:

  - fixes S_SELECTION failures (formats.cpp:1489)
  - exposes OUTPUT crop/compose failures because G_SELECTION now works
    correctly; these failures are caused by the separate issue that the
    default OUTPUT format has zero width and height after open()
  - changes REQBUFS-before-S_FMT from a WARN to -EINVAL; the related
    reqbufs and expbuf compliance failures remain

The following known failures are unchanged by this series:

  - control event subscription
  - format description string mismatch ("Y/UV 4:2:2" vs
    "Y/CbCr 4:2:2")
  - default format width/height of zero after open()
  - ENUM_FMT handling for buftype 9
  - TRY_FMT(G_FMT) != G_FMT

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Young-Jun Hong (4):
  media: exynos-gsc: update the frame the selection was validated for
  media: exynos-gsc: use the single-planar selection types
  media: exynos-gsc: reject the read-only selection targets
  media: exynos-gsc: refuse buffers before a size is set

 .../platform/samsung/exynos-gsc/gsc-m2m.c     | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.47.3


