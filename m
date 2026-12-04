Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC40D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRjn2PhZ;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bIPRwFrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=; b=sRjn2PhZCsN+VY
	oLx2YBjign9h7lrQ8jEcuXp4WaOqvaKrajmoNPOdQ766TUUOEZWs401cqt04pcYEn8ud6NiHuErkT
	rMOnU5oMHdbQGbg2Kd8/HBZNmnDQZoIq8Z1yBSFE253oTAZOKfeXfckqct/2GbPZsxp0eC7r4A99c
	wPUeDVKQxlLRVJxN/c994vP0P/W4cTbFChYpiBSrlbfy7yDubqHsK7B4HsCVCuOFzHryQTU2vSewY
	BwzKnsDLlAgJX0v5HS+9Yn3zHSjgpSfpOxXRE4URTggMbjFm6Gt/6DDityxbFvp5dbd1RNL16wCRo
	aNTu8LCLQDrnrOM1dwBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUOm-00000000dRd-3L1P;
	Fri, 04 Dec 2026 14:36:32 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUOe-00000000dQB-45vI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:36:31 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8451a619da7so715727a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 06:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796394983; x=1796999783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=bIPRwFrf8TTI3CwFuZx4hraB3X91W9a3wERbL83iPfO9rH7KnZ6EE1D9qAFE8R64VF
         gvQYvI4qZ4ncMDsTRJ7R6Qh5SwR3gKc4DkwJzxyy736z3Rt8dakq8x/fA8lJ6VCFg86B
         WjyKVjxi2CvxtpxA7MCMxds0TW2MziVkdsZdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394983; x=1796999783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=Re72UNCgj0ljStETcc4lNVnZSZfNXdGypH3k9rhYosnlnLa9uj/f8cfMW8iAEs1Bsa
         q9u78ES2fMQHTb8IxCl40gjyinXnw+jms12SooxPDAuKJvBVT701beH9m5aejNCAYQgQ
         6tIFXfyj9C1V5Lp7uQvFHcvvQh5/q2mujXaCeA79Rrvcirejn5qtiG/QIdelhMRUC0Kh
         dq3TRJ/dBz51QmaYvk8UDEzfK9NneZJ7bVtowcokHWcsXlxvJtUQMTTZ9ELmMv+53SbQ
         QO0DjoGkT1AI6E/WvTGmPs5GmqnlB3mR0ul5bHflyRgJz0DgLUT77VmJf+6qT3SHuq/K
         8Muw==
X-Forwarded-Encrypted: i=1; AL+hErFa18nTh2/Z3R4VSvCsb39OQFaNnzXJNxyRA/RkqnzNynwzx9p0H2Qh1cIKByUIxmDOatmT1hqnY8EhoR7ZReeO@lists.infradead.org
X-Gm-Message-State: APuU4Z9/LM4/VadtphpZM2Cefx00edMb2os+nCutTNcs0ZNCduyLcdv6
	36Q6skCd7EjcyT2aVEYFOVMFBFMjq/iwMXP4m5o+iLLCV7/oFAhLP/RIpZlu3stPyJE=
X-Gm-Gg: AZFdTZddBrQkrmffmSJvpnCb5CEa8twomORbIxEpGt6YBg9hAVPNMtSuQBRl885qRLj
	0Si2XPWFNdXvrZg0kb/vv4svHaijyrv6K7plfOpZQC1/1qyHHkYJCEk3Bn7exy1bzR1l4YYvbaZ
	JniMNk4lnzgOA0HLGi61dUIX6Cox3tfX5B/xRb0AQ5GKqz5lPzSYTzRcHsVg6gZgUhMlnsx5FYg
	BYM6Ftihu42D6XUmZ/wJ5x+d1eshyfArWDWJGf0266kXhe28QnRlgG8qrFBmN+/+N8/jUSkgyJd
	b5lj6vhVlqPhkLturdIsl10Rn+FzCkKmt9fxoIVexrlfCXnrjIUUCr+t+nfrkwCO3WOsNkOqq0q
	EdxiLbOfniA1lxIFk8gxYk/Vnkst5AhnCQbQS5ZoNHu1vcHk12zfcCWcMw605yZHHI0iwB3qyn/
	9dYVSJupT40ljv2wJWn4HTlrkotV04aOsQ9pxoBLJYbo3BfYwpyuh7AvnoJT7e7KNHD8Auj1Nz6
	WRKTcwXSjsJ1LmduxcYe43EAxWy/hSuCRTtPjKpFilSbuSyLEhdsItp3sXJIu3gflfJGIUO9lHk
	Kol0Y6Vx4p7v6YSRFOyHp5rlqGFbN7aorAa6kZrWp86GFGVlRKlxd+xwug+DDzPJ7YAUN3wG0Q4
	duFAgjUPvTdgP
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139;
        Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com,
	ddrake@baylibre.com,
	royalnet026@gmail.com,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_063627_107520_BF51AEA7 
X-CRM114-Status: UNSURE (   9.45  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong

