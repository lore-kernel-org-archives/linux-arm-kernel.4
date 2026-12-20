Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF8E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zA1bdlau;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQwkZl+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=; b=zA1bdlauT0R1+W
	60JxOhzVpXTOgb2I9FPjF8RW/cN0EcS4VddcjPz6509jJ6vEZiWG96U2Msio9WJIgIdaCTq3mAIJD
	vfXSnilQFvuGtnUE8KVdyHffk7F5lUhcZj9RFwe9oTCDpsjZZ4wn8jINuJqLEL7g9TtF0kO+Jycmg
	0SSPPZsUB1peAZWdL58L5SPnMze2dxETDpfzPYqTV9w5NJoJ3WIjed2mqcWf0RFzyMumnErHhQPqG
	xrt868yNtJvFkJJO8p752QMSMs3HewZLFpl7VqeZTCxn+w31ej+vqBJipyxBNJ140+E6HEkkeDhRd
	oXNLWeDCkzC21xmc2Dng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ9W-00000006uRw-2lH7;
	Sun, 20 Dec 2026 23:17:18 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6E-00000006snQ-2cIA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:57 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so32493295e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808433; x=1798413233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=aQwkZl+dJ7X8mvZiafw/ChvblDG6bZ/LbyeghWNOYw2X1Vew0CsU6KJA0eNPBW99R6
         3Lyt9Fm8pHLMhhqj+Saol296c/4JrJtRtczcbMHNOTF8DTY2KLh9dkUFKw05a0QQA1YC
         c+d+E4waUILqOi9Yedt39hKIVT823WZ/QlXlwPcXlnyATajlv3bPxPOgs4RY5ih5XOLB
         gveIEMQV99b0/CXr7jvW7tpsoToG79PFlk3HAZJufZoVvDL48t3Uol6pUlgEHWFmFXAB
         l4DrqIdJXlN4NKEssgaUjqaBgKj3NFGWW4l75trMy82R4StWfRb1KITkbKbPTy6ClOld
         lqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808433; x=1798413233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqquBQSk4jlrMN+RN9meOyWbkPOjEt/O0IyRKwommtg=;
        b=ZHmxzXwK1r/HmfF1xhM88PRf4dPeUICm5jstZtzuKjw0T6aadAiqFYIxIxt3GYBouO
         Ybd+feA3d1/e2UlGAH9N4CQOYJTppz1NjpM0uGbrQF0bXbogIfAIkRw/S1SmnQiL7GmD
         NAR32ZMDvPVLprlq4GIBzukzHtfmMX9gb0YmmYcSd3Kr++mV4y1RGOJA7BiViMkf2F3Z
         NHPJj4UtIzqjbj55Kjxj+axkwOPnKMX7rsgr6oJP0jtbvIVzNTIvj+3KRW1XCEgJZ0cJ
         /MgrjJuvt5OP6UzSXAHRi1MaE2fPso7ob3v2qaQ6T4Notrv6zqlvUduwG5e31M8c+TI+
         G3zg==
X-Forwarded-Encrypted: i=1; AL+hErE3BEny5Lh0eyldJ4imeOhqkFHnaU96Kx1D51fNn+L+tRrvqfDhNI+iLyEzvwEIuU0e6nooQgGRBsWI9TQyn3sz@lists.infradead.org
X-Gm-Message-State: AB4q+uEN8t7ujPGDihwXJfYPOzl/60mBVkKgIdjuWSz+6zkK5aW2ejkD
	ANg4tUWOp3j5PZxoTt7dPRe/9exFzw0OIsCsBjtNdg+pyM01lenEpl4X
X-Gm-Gg: AZFdTZe+c2e7+LWjSv3QP0YjsYqf25ibYgKEa4G5TmlNSW/9F5od2/93XYXIhpoH5G1
	r39r16r6vB+DM2TlX67GDS5w8y6g8S+kHY49r202kL+7kdTaC98xymE5z88+Zr39ZhZta5Uemnj
	rgSm0fU28NRPhLYF+dLIXjTiqVfl3SXe8pIMd15IAdZZIc5J4UQls3eAxtoyfxpjhmPqvr/J5a1
	7eiqHds5NuiRlF+rjYNkLzujbcVO3vTbstLhiSiNWoI2hAkXHWc+YNFtSlCCO938ibsRozHf7zx
	4LWl0bUvVTVgFGOkQpRTQ+lMDape+OOH+ZVKHFdEcAycel98jSZBPWlEp2F6tpuZDySJSAVTFap
	/O3Nq1RztCe+0R6/MIulUBX6lQ+Q/8hU4xcNkIlFMRzoL3edrFf+EpTmbMhdy6eKBtD6pxUALaS
	Vqulx/xKECyqZlDoJcrLpbJ09FgkK1ZSo3z3hNyKd9umnGmUkcPcj1Lqk76Jif2SkRIyYO4uEyw
	YhDJ1wa4UniBfTvOApLQMhhGh2isFIyBfUxZqfVjW1ySHHgz+m3hwvCbxe4hbLg4kyQ1JBGKG1d
	eAIteGYkxHsCVsLN4RGnkbcbr0xrh9xXOpx0bGNxfiRYBUYxbUL6GFGVjFNLg8xWFyp4ke9b4HA
	tEzhFrKXYhEDeNeF7vpBMSEgO
X-Received: by 2002:a05:600c:310d:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdb28a93b2mr90738255e9.6.1797808432781;
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm12655377f8f.39.2026.12.20.15.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Joerg Roedel <joro@8bytes.org>,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:51 +0100
Message-Id: <20261220231351.41262-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151354_758179_496FB327 
X-CRM114-Status: UNSURE (   6.16  )
X-CRM114-Notice: Please train this message.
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

Hi Jonas, Chaoyi,

thanks for checking -- agreed, and v9 (sent with this series) does exactly that:

- 04/13 gives the NPU MMU a new compatible, rockchip,rk3568-npu-iommu
  (added to the rockchip,iommu binding).  rockchip,rk3568-iommu is left
  untouched and stays on the plain v2 ops, so RK3576/RK3588 fallback
  compatibles and the VOP/VPU MMUs are unaffected (matches your Fluster
  results on 8 GiB).
- 13/13 maps only rockchip,rk3568-npu-iommu to the constrained ops
  (GFP_DMA32 page tables + 32-bit DMA mask); rockchip,rk3568-iommu /
  rk3576-iommu / rk3588-iommu are listed explicitly on the plain v2 ops.

The ISP MMU has the same v1.0 limitation and can use the new compatible
when its DT node gets added.

Kind regards,
Midgy

