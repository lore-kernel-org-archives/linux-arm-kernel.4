Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518F9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IUUKdpo3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1F8GI6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=; b=IUUKdpo3M+Ntbs
	mHCJgCFapTrY47Zxe/kVESZ4HpzwqsXii7+tEhbKFXhxIkf1HZYBTwTN5CdM4RAAuZInUbdVYb7Uy
	Vhvy1yErOAfWdSwdZnxiF805AxP2eqd5+cWOwfaZ9/wS862MMei72t3CYxtu5jaBloBxNC9WKnF1X
	iM2rRrWSf3BebO4kn0dmgZIzBDZGM7/2aktwlWkMrkh1y4dQUPstWfxW8TYlfFm5zPtX9Aw8Mi9IM
	iWEGYRVi2MRDknSGHyZGiAJsBnhWhM+ju2uZkF6PagqmG1pGVnx1tyv05V1uUUyZa6zK6AB34HkG/
	hZkuZ9+03cTKf1CcT16A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4c-0000000BEY6-0wE7;
	Tue, 15 Dec 2026 17:12:22 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3R-0000000BENp-3Nyi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:16 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386bd881d39so2006981eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354666; x=1797959466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=y1F8GI6SFRthebYaZxbt/pskp3K4GN8pZ85jNbmWd3J25JOoIqjq3ZO4FoR0dpdnCB
         mrTD9ZX6aG44evzvBLMGDWh7OkWhGaR8aj74uhgSIgZ8duKPrw4BI5NbFoGPBnCcDDFB
         2e3PMj7xkS7H/4uzXLYdYt8M8vJmCs4aeZmafYv3sBqwQPRYXq+m99TWlUEhd/LrWsYO
         rHhKHvawesVFKXSByMixiVtXJ/LW7OkIBAwYzVjMMYU+e4wwcxry7lnPqDUeeD19Vzmg
         8g+c86tjuPRt8nZ6VvrWEUxYUscIaFOWQuABRssZ7N84pjKINdiJIqlPHc34G25Emvw+
         nb7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354666; x=1797959466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=g3z6C57i7vGIFh/dD9qfKLnlzECVDETl7yvK7lxM6QLId5Tkwy9yTmGHXPG+sgQb2E
         rWeJccXX00g83aDj3Af9OLqlOKcnXOuzc9NB51KZ8gFyYW3iloCFRmOtB813tptoKHML
         DInXBXXbZnFfQGD6R886f/6bDy9C+XY51J1wXysU0CBiNyaRSbg21krLxbKeh3xbuD7j
         +Us02qOp2q/pn9YT7PXPNgQqNgwHZnqWyjXJTjqt0609rIyzavQG4jlaAIJHwQkGeBHD
         ywSUa4FJbVAqdEca4l2TLTMnmS2Qns/j8oRYd5psvalFLSVAO1HsMItNTwGK2PEJOtWA
         oGng==
X-Forwarded-Encrypted: i=1; AL+hErGSWrRqNw5XsV/hmuIc46bX1E/AjuRMJ9iEPj4OQ2wP3qmLBPXAlklvJJbtoy/5VjO9j08ielFxvIB+A0EQbhJa@lists.infradead.org
X-Gm-Message-State: AB4q+uFngQ8rrBOVLahIXCWDUakaCEVpQmR4fcD9wyHdrD7UpHVy8UZX
	yn7HbQjAdKJHNH4xszy3PMr1nSAXmTsd4ZZA3p8DXIjqOQrPNcppnjo8
X-Gm-Gg: AZFdTZehWZgycd8Xd6bf/ZxR0cKNamfc02mKiC7wG9fC6rWuE4tsIHfMxXSOKxkKZuV
	IvqbevM6EsT/FL75jomyfncmDno4z783NxVyMFy65aBp87PP1JQ8mO6WzXL9MzufZMO7HMhaJNg
	kmMfPsFU7BGmr8Wy/7w6V+QAPQCtMVJYJBUpGciID3qPsiER7K5rZqyWvHAcUuvOZGb50P6nUpi
	+lIBZWtZkeSk4UeurYLSIFBoYJKtV3h1CnGgKd9Gw/MB2hxyC/OrcqY53rCo+HYcNjB5369hWgB
	2lWcmRrae1ZX9CPEaCjdGPacFCGuUFnLwrrAG59HrSTcTDMVb6jaR8nlTpb8aWkEpkWPONN7FWL
	ufWTituUlcPVSAOY7aIRt3gTpoZ5cBQa4d3eAo1NFWe/pR1brtsJ3F6EM6TB6AtbP1ggMn4RLj7
	aUa1wWHp5LgkidvUe+Ran1XKKE0J+2ugxhg77eIs6VjVL7tP62PhPFj1aRe4i544xLtBAAAP3qd
	dzQetfoWqZ0Mm4WpnswrB2/MvF9IuZ0EtJEotQvjXgCkUz3fLcawvDEIji+Ykx6RMKGsM2XD6XD
	zKAW5Kc0u8a+LUmfyIBXqf8XFX4I8k77jYifOE3WVPEu7WcMtkNalbCKVcJTZLAAZdZlu9/GGnE
	=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr12811723eec.27.1797354666242;
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/5] media: verisilicon: Report fixed JPEG colorimetry on the encoder
Date: Tue, 15 Dec 2026 17:10:45 +0000
Message-ID: <20261215171051.2074901-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_679292_A04B4FD0 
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:55PM +0000, Arun Iyengar wrote:
>   fail: v4l2-test-formats.cpp(892): fmt_raw.g_colorspace() != V4L2_COLORSPACE_SRGB

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): the colorspace failure
is gone. v4l2-compliance was 57 of 58 on stock and 49 of 49 with the
series, no warnings (fewer tests ran; I haven't checked why). Both
queues report sRGB, BT.601, full range. The samples pass through: luma
PSNR against the source, compared without range conversion, is 39.5 dB
at quality 50 and 49.2 dB at 90.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

