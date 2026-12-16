Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0361F606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SxwWs3Fo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+L3fSBI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=; b=SxwWs3FoB+dNoo
	l7P3VMDoXp4VKhJYlO1XZrts0/U6MSmaaJ+LU7/m9EPM9a6oFuEiPMexqZwdMRYenGtoKSp/2SPLg
	9XiY72V5A/+7tAJFXIaqlb8GUE411JVn0bQspxem1XeVCYa6PZw0Xt9jJ7OsvtjP4QI7JC1eJOuA2
	KkdXvywICmkHcyD4MtDQCKH6vMSBqo/i9hkQG3dmxR5QEcQiHpDiXNiiTL6YibvNpyCsgOu5vNnLL
	lIUce3r5WJi/VxRUMiy4EsQJaoSqQpK74BlBaJBOUbxHeBIfd0pi3rxp6Yec4aPb/rxu20e8iwCmq
	4XPxtu+BluajiUS2mFmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7o-0000000CvIc-0iWs;
	Wed, 16 Dec 2026 08:12:36 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7Q-0000000CuaQ-35ng
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:12:14 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4eb245bde3dso26503f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408731; x=1798013531; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=j+L3fSBIROkhwWhwSjP0OzDqivl27UgPDrGOTQu9I0NYxVtaXhnaw5k8UWfrw1tHTd
         f4wkzCLI1dnKjB3mLv1x70WsxwCLOK/yRISv7yW3Xzj04AQ7CZBiZABzxWyWEBp+cq++
         nAymjprJjq9jXCJwQyGIxD6ihOpzAD09IJZ6fLO/o45XnowX9q0/aziP/m1uGYGdpbfj
         Lpw1Mdu63aK6YiYX8hPa6Uc1BOpEcPk+gCqVjRQM89WFWzeoH247IWosHAeJGJ620B6v
         bh8OV2EDq1KrQN+excS6ezCPgLYq3EIjpWcY40GTrvnYaUzYkEFhuEcu3mT5DrNvwPy2
         cp6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408731; x=1798013531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=pcvdybZbPHUWU09r3L+2khcxwyaV2YHl5K21bk3d6GkcPjNWLP72ZXXTFUr8ACV4pp
         SgYmIiYoCqzM81BcMktPC1ezYENODINmMi4+XcVjI55OoYNvg7FzsqXMb0h0LZTaJTJ0
         qZgiqxNbcY0BrK2qtkCcpuy5XoXTnyN800AmxywFTMy1Ng0bD2spLa4GM/kORENaL7XD
         JmFI2BUqUP354a8x+uCUuOJ441pijL/h60YcxUGFX0Tz1gSmmGHHcKjlQ6qWaFo/m1Bo
         XqmGdGUT96eVCVT/8DurA1yBbk5PncuLDy3cQNG5kfzM+uQraFzuH8nXEtK4QdIzGOxc
         W4YQ==
X-Forwarded-Encrypted: i=1; AL+hErErweX/ga5E5nBfbQ33FkRHlzrkAvTo7U2+mQ/6B7bO3RfXwP4/wRhEC+sci6Y31n7Id//lRqhkMnQ8nIOPWM6H@lists.infradead.org
X-Gm-Message-State: AB4q+uHR3sDhymE5wuOWRYSHAyW6TkPD41FBPgvjTEmVLuzdzdJcBwI5
	e7fbm4pLMc+fQ8lxZFhgU7WcSMyCMXbnJy+E5zWCiRXAWEFlvy+kQ7DDAFAXJIjK
X-Gm-Gg: AZFdTZf/jX3rCGMuyUpr/GbD4pwdOIVaEdR4fwzsIR8PivCA7h2G+o23qZA4J7IF48H
	BJFMvXque16EVQKGr0mD7/GlHnsjKdxZvLxucJ0RaZvunCIYOb8Kwwdd5HY301wHneGqwiH33uQ
	AOKYdpM3nmQWWSl/DsUl4p1yq7SJ7FINZhf2by34MFFHiiem+NZuXj5nsvoTV3kOMSdQ0kGsdpi
	ZGwthtq18fbmUqxNNpSasmGsUCkXrkLYsUM2dDKX6ATE8UHf+XRBgiLSxqs6C8f3xbe+5OsKC6T
	ApuT+YPoIN7Vgw/9ABwVBn9zdQGWq4tUFtcxW2QLEwYXXyt3k0AIbJ45vGq+z/NMw6xwuQvFD1X
	7+gxFrfvjSlP8k2IdR6UX44DIZbBnzq2ur93P1uUl3m/bm5Ge9uigs5pAO054sKC/wB+dILJTgq
	P0WCrR57xHsWt6DRe9ppJl6aKSUtgtYPmxcD0GeVI6xzfbUeUOpsU+fLFY9mGSDoSHcZLIQJwbq
	p66aT0VzeNbiEd9OkHMUXEmCwJYAudEAoDZIpk6Nc2PymbUMz3HjQYspbSewD/beTd3t9WCS4KP
	70mw9Iy0B2MdJnLjLlbOADmUnVN0tunS9lJOxqjq6N5L9il61mj4CkYKNmGV1XH7a8ZMc8+C4fA
	12eDm40W/BBaGbFZXNyCj
X-Received: by 2002:a05:6000:2310:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ea5cad0f2cmr3711210f8f.43.1797408730963;
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm3783207f8f.54.2026.12.16.00.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Midgy BALON <midgy971@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	xxm@rock-chips.com,
	gahing@gahingwoo.com
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Wed, 16 Dec 2026 09:12:10 +0100
Message-Id: <20261216081210.2333416-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001213_018386_1E027375 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

Hi Chaoyi,

Thanks for the review -- v6 (sent separately, [PATCH 00/13] ... (RFC v6))
addresses all of it:

- Cover: subject lines are rejoined (they were split by format-patch line
  wrapping), and the series is now ordered by subsystem (dt-bindings, dts,
  accel driver, iommu) so each maintainer can pick theirs; happy to split
  into separate series if you prefer.

- 03/15 (RK3568 SoC support): you're right that the noc_init callback was
  only adjusting the frequency.  v6 drops the probe-time rate change
  entirely -- the compute clock is left to the DT assigned-clocks
  (200 MHz) and later devfreq; the NPU runs jobs correctly at that rate
  with the power domain doing power-up and NoC de-idle.

- 04/15 (reset before detach): comment shortened, and your Reviewed-by is
  added as offered.

- 05/15 (keep domain attached across jobs): attached_domain is now
  cleared to NULL in the error path (right after iommu_detach_group), and
  the long comments are trimmed.  v6 also caches a refcounted
  struct rocket_vm * instead of the raw iommu_domain *, so closing the
  DRM fd can no longer free the domain while it is attached (that was the
  postclose WARN_ON in rk_iommu_domain_free).

- 14/15 (iommu): per Simon's hint, the DTE being 32-bit only constrains the
  page-table location, not the PA in the PTEs.  v6 therefore keeps the
  40-bit DMA mask and only adds GFP_DMA32 to the table allocations for
  "rockchip,rk3568-iommu" nodes.  (The NPU's AXI master is separately
  32-bit, so GEM buffers are still kept below 4 GiB by the rocket driver
  patch.)

Tested on ROCK 3B (RK3568, 8 GiB) with v6: conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 99.2% exact, ~129 ms NPU vs ~156 ms CPU,
no faults, no WARN on fd close.

Best,
Midgy

