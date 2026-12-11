Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E4E606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VwYcnxkd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cdBs4d66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=; b=VwYcnxkdZVjkcYSTjtg17ZBUS3
	uKZRaHxhjj+HKP/f9LEai+Gm6K/Y+aA/qewxxePh6vbHjUOSd+1HQnO38b9iJZdJnIHIcL0p29RXO
	LV8C+3aoKKKbtXSw/3DfUlQlCnAjqx7fcwgLtS7T3zJeV8syqu8I9m0jyR1/qCU4oNM0alGw4kALZ
	a34jnmtPfqipDzWKTUzVqLDJUVdHzF7aIy7Rb13j3mjn/OLhZKWOR43PQB1ykZYZ46zh/2NXrn6Lr
	s4Sx0cvhUnNu9yDIJ/MVMhOOg7wMRn1B+d1Br2mSVuRExJWJnQP1+lLjvKZ09jYxqMnFaznDG3odF
	hjgs5OuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNx-00000000KXs-2pDG;
	Fri, 11 Dec 2026 09:57:53 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNm-00000000KRo-0T8R
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:57:43 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4fb73e868aaso688895b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 01:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796983060; x=1797587860; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=cdBs4d66tVJRUj3Swjzu/9DUSFtXt8R/U89xqTPGH051wKf619MuuseVsVK54LSO47
         m2C/9HnWrLUC0rm7cOi0SoYDhHXRIzdo98gWxoMNk/yiApL7GII3XDC7ONsOr5dkWpF7
         a/aYEKho+/cpMh0IoyJ5nB2taW22j8ePp023TXYsfCd4P66AkoSz7t/xaJEKTp/rkf08
         S8BNVMcwDWJgZh8Yb+6EHB81wO4D2kRcUcIZNzfIADxC9UCjSjPFluf7+uYOfkB+76wh
         d6P6lG2XioGdSSdButvXNKMFvHXeqQ8oqx1mvhkDyE+QfMNkV6ZuEBnJaksMB/M0sbcS
         BB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983060; x=1797587860;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=btOi7ufsia+VdZZ3oisbL16KhVy55ViQt0EseRbFYWo/QguAizChg8KqHrBdiNy0sc
         LedHS1myav+csZzrFhAeWdsnzbqC1xS9JD2XzGehE1djPyS39JdakGCZ0YwWQ8/mrhI6
         b+CWPGw+8Lo2uPoDBU6p6wdZ46fQlmocRHfj1B5ukZEf5ODic3LSnwlPcPAQaFW9BPTm
         JgEh/M2w1KITCagMnChNklopyCXUFaEguG2TRnAD8GbcoJftKWi+dGUuSn4noJso4dIu
         KRwmiocJWQuk8T7LHsSKD3XLq4TJSemYevyJ6Mybiq4Jg/uWeVmVHnb/HhRRLNq5DiW0
         5SgA==
X-Forwarded-Encrypted: i=1; AL+hErFe9Yq1Ij6/nBPdD7o2iCIJ3VpPKp1dYn1F2wYc3hkRbcfmlV4ahzdeMg69K08Nmk710LyAqlXMwlTFXLz3n4xy@lists.infradead.org
X-Gm-Message-State: AB4q+uGgU1HUefMrw44Umv2EWG6SfUILNRtPV1Sit1fdhKy4RWENEt8c
	6uWKI2NHMIfhMy7qWfD0u1qAbVwSlAVeN2cIPpYrP6n7cduj5JZDRjdHVwhM4cJ5sy4qX1V3qtP
	5RhzBiSxdIg==
X-Received: from jabhr20.prod.google.com ([2002:a05:6638:7014:b0:624:4c19:b701])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:538f:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57fc6135cd5mr2361142b6e.27.1796983059912; Fri, 11
 Dec 2026 01:57:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:57:33 +0800
In-Reply-To: <sashiko-outbox-260295@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com> <20261210054845.1646409-2-yidilin@google.com>
 <sashiko-outbox-260295@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211095733.2629239-1-yidilin@google.com>
Subject: Re: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: sashiko-bot@kernel.org
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_015742_152763_0B9B06CC 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Now that I2C_DEFER replies complete instead of timing out, does
> mtk_dp_aux_transfer() turn DP_AUX_I2C_WRITE_STATUS_UPDATE retries back
> into duplicate I2C writes?

Yes, but this is an existing limitation of mtk_dp_aux_transfer(). It has
always cleared DP_AUX_I2C_WRITE_STATUS_UPDATE, so the retry is sent as a
normal I2C write with the full payload. Before this patch, the driver
never saw the I2C_DEFER reply to a write, because that reply only
raises the EDID receive-complete status. The transfer failed with
-ETIMEDOUT instead.

Sending the write status update request correctly depends on how the
controller encodes it. I've asked MediaTek to fix this in a separate
patch, so it stays out of this series.

