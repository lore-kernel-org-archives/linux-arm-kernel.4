Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FD6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hcoiz+av;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LWoAARBK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJxCdmk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=; b=Hcoiz+avvNkFI4
	SgO+x6TR7i2a22Hfz3/00ijfJ2ggTYQQX5kZSoH8pQ7eo9bo+DahVqunzrX0DMqM4YmRThR4hVyE3
	wxknKz+pXSXXDzbu0+PIuRjSHvNdO6GU5HpoWhumCIB4b06lAQbTBW1j2NDq/1xjUEq4kl9ACWq+/
	jULAR+reEI1Um9Yo+/+9+lioD8xzXH4uaeLdb76xAiy6hmDUeyFScGZ4pyayhrc/NhHh5ZBduWwZJ
	07Li4P2j47Fm+j6OzgiREzWEq6NOD/YggotEGKSSWiSyQmdtlUKRN9P2zrDzEkCrFe+6u1VZCA8kb
	5ahHgJTdL+UqvYb4t+RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVIL-00000000lyV-3XOf;
	Fri, 04 Dec 2026 15:33:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVHA-00000000ldg-30sz
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 15:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=; b=LWoAARBKQhBYUxQtoO5+QA8qym
	HLu88C/qED3BDEdu+myDWgqrDUsbaQy2RAFdjqQytH6bNczezILSo0d0K98udlMMhls86Be6R4+sX
	F+6pOnqF598qaHlkEmwnhmUfY7dHhXXKnCmyw10ctpMRHQ1gArxiOrIk0HSyT8XGvYo2UeiMF0wxd
	BWap+nCdX7NdPb/8CjqpjSY3pEiTz3c1C/Ptn2hXEoiODj2a5wh/6UaJA55h+EBxx3aCem/AWCfis
	kuER+sifLXezDRr5dSboSjRv7DQYZqh5r3PeGMs8VW9BfIJWFiXCjswGVJzE8nef7DVJHEtTX7WO9
	whnaa6Ew==;
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVH5-0000000EX3U-1v6b
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:32:43 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4b467581b98so8835825e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398357; x=1797003157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=nbJxCdmkcrSOuE1GOg/DOdVZEhgPYd63K4Cg24vMaYFADaPCPyjyciJtvP430t+4Yq
         sOgF8ozYizR6RZQT0ENEO3P16EHWqCUcm8RadAhshCiVwhwlb0foeCKemI1JQLz6K0UO
         poYODbXTLGP39OzedSztf6phyzDQB9mQ4LbgZiDkeACyJW0oTUtnlV70Ov45EYEyGAjA
         ZSK1CiHUSb3D6ZNS49gWBbFCzrAoIBMAJWd1Em76rwHn/WV/7spVnzhbzJJO6Ibfs4VF
         uPwrhXjsFRboU7iSVRSFUfPX2NyhS6xJKUNitESEhlm6TU1EVcQ9gaTo2PUTzNQMw/HF
         aFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398357; x=1797003157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=xXiXoA6Dn/ucPLXI08kPwPVboDahs+63O19xSi3+02ozMhLewy+5JrcAlJo4BU4de+
         YpKWz+aQfifRzkiKa9m7w33B2sZSHc+/E/np9bQj4lxqKY2osNyGUoUvVZY0+gYjRLxj
         KWvmCLpAiayro55F7EchMkQmMHBdpc+9NZ0uQiFrLmBYZYcW1zwwL6VKboOAoAFS0A13
         uxasAb0ccjNZqKSEE4KNxSXp4gjDFX93dWcNz2hQlOoy1p8DMcT8rIeSyF/+fqGL7F1Q
         WdH31YmKco4hHCZ6L8UZ1ktVqQb8sq7J9WvgL8K/Vz1KfaSg3y7m8BeJ8W7SdtG0DbdY
         z1bg==
X-Forwarded-Encrypted: i=1; AL+hErETaC8Yys9HvKQHWjeEtd8OojPP9VWR6yr3Ars4uysg9S1yBwzdnpHGw2V4LoPxn8LNi/1ThlGu1/udbyvjcyQS@lists.infradead.org
X-Gm-Message-State: APuU4Z/vCJhls2xO7BAEpt6owTdaCUc4kDRpTIrndg8+RGfWN5N61BGe
	xeTmkowpE0r+jqrpj0iCSoBc7iod1lBGY5m1MPCCm5wOoHz8Lut6DBs=
X-Gm-Gg: AZFdTZfH+tSTt8sWWfVx9rTQv0UDhs4NpvpkFLQAK8gqVvNcJ6C+Gd38sImcyYk5UjG
	5n9ugilLKBbCu+yjq08nHiOV92JlC6U8E37Y8eybyXs3GgJBuTU5OQRE3j4iRQFrXiXYgbQ9m8Q
	DQPTHilIUQRc4L7fjp0teyrfPpnxjLK6ovvRMXWW+neulTDz93hQXcNhoE9EdFenyj+GU47RgzU
	b+Ey4YGYPtUVS7a9i7Hjq27o+rVw+bvFJ3bmlvGsl0G48CKAy9yZn6YLTJOs/WG1HjroxBtgvO8
	W+uJG8vsGX30hM1/OTK3Jq7JrvkS17gBev29A83jlPWEO4qCLHA8oUAbBRtL+4ozi69OteaBvgU
	VC+RhjgvREm4/pN3AmybThybf8x9uPNhSVCetAXg4nAhkbZ0+BmbCJNn0+YJTo74DG0qZQDrIq6
	Qa7uIJYHnpFTzBlbdiW8M1uwSO4jMJHd8thSegfNHmwuBtC3hIGQtyq7FWMyQwVpB8A98HrD0GE
	B0eFWqZq7oIibS98SYayDijIgMxu8d5IYxbkwc6bBHJcYQTU+JGtmn2NDHY8eVYKZQuZ+Ahlf3a
	yp6zAHceOIvHSbVTsmZvdFaRL4o3coDFfKhQOOS/NKu37XZvIG3f+3+KT9RRhJlF2VRQS2mllms
	AmxceS04AuRou90Jw
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr42962115e9.18.1796398357232;
        Fri, 04 Dec 2026 07:32:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.49.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm65722055e9.14.2026.12.04.07.32.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:32:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 16:32:26 +0100
Message-ID: <20261204153227.7794-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_153239_585226_81DF56E1 
X-CRM114-Status: GOOD (  13.50  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robin,

On 2026-12-04 12:00, Robin Murphy wrote:
> If you reach the point of creating private abstractions of entire
> IOMMU API concepts inside a DRM driver, you should probably stop and
> think "Why aren't other drivers doing this?"

Thank you. That was blunt, and it was right. I went and looked: no
driver outside drivers/iommu walks the reserved regions the way my
patch does.

I am withdrawing the series.

The driver already does the standard takeover. I think the real gap
is smaller: the VOP2 is not stopped before it is attached to the
IOMMU domain, while the older VOP driver resets itself first. I will
look at that instead, and only send something if it removes the
faults on my board.

Thanks,
Francesco

