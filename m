Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5711606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UnUY7VAh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLVQAxyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=; b=UnUY7VAhkMQMl1
	lN+Vcuar0x43fipejeQXVZI9KbUvOyoOjLq6xuWE+S7Nhf9B7ESh262MI1A3uDHj5NVD+Mn4XWuMK
	u6VgHpEQbbKIjLpXaITnjvF+ua0SZn/brLvDU+Kwv1yCWawwdSipgXiMzU0uSvjOSjsd55yfOw+DS
	uv3KUGC85KdAqwVOFyDnFdKBvBLRN1jrFE+inW/Yt1oaCX5TLu+4UwLPkaWK9QQEFWuD/FQfoXr9k
	bujpzTjOiDFHh4P8n51J0iw//0wwHG+xDd39H7eeIqU86v3XO4apq8A+jIQp/Bl/DLcJ7q1pP8BaL
	H9fVkAfcWMQhuYOeTrMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5EX-00000005TJr-0FB3;
	Mon, 30 Nov 2026 17:32:09 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5EU-00000005TJI-23N7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:32:07 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-4f14642adb4so6575933b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059925; x=1796664725; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=mLVQAxyq5vJYuP27WP2qOU9OllIdTE4npfsMWVA6Yjt0xB2k5OoD1S357oq6ua8wAY
         xaVpRdBx2ezmr04JlBVZuw3PKJPo8YON1/ben8Ekoi+RSfbU4HJCmCBW29MAhznDbsTT
         d38gKlHeT1BACLd1e57/RFKW73W4lJ1LUdaU5TnBBxuVtvsa9SpEX9hySAOTUW/svPIB
         i+MEHkUMf2S0DnG70WPjvQkfDXJ/eGIKLynxGew+QVmEikvr/T1auQTNaaz2EKfbBvAZ
         vm4KdMKn6rY6FTGue2B2LMkW3v5N4+r0V0jfiJbWgO6C67sMjg3cbMuFDSZ6PnsFCGb6
         2zUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059925; x=1796664725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=L9oe3dxD9qC1KPI8TqJD5z8jauH90GguHFevXu6m2lImzbGSYIVqN6lTCqYnrO3nPe
         zeVOZZH17ZxOyG6bQXE0xVBmYsv+59giAJKJcRvp+tWFnxrmJY4sLAaRNRY9J4oA9wMK
         QdPMYCmYThuHilGVGL7YJkwFi4ALGtCS9E8dnV4CZCAZ24UyzNp/z8tFRoY9iZ2IwKqD
         CXX8xtLEx9PXmWuGtv2gLw35P2EtXDhzz5/939cjuPm3ssWy9vGC/fMmyFq17M+CrMwM
         6+DwoHgnXRnO5t4sTWMHVRPYNIsL5jVYRjUpWsrCw07Sgwlhr3nKV8llzdoGTp9KMlwN
         Cwmg==
X-Forwarded-Encrypted: i=1; AL+hErHzJSMY12ABuCBG85fmbmLPHpZEDgWULHFM36XrfO8ZE5kj9aaA79Ye03Jgb7W5zZREe4ZxwaVy82AfLGlD33+u@lists.infradead.org
X-Gm-Message-State: APuU4Z8z3dmE/u6b1ClZMqw818pGGrzY44ANqTcgN+aX3pXvZNvRANDs
	OkPW82e5SX5fyCgtDelBYP2dC6xPsDkkE0trcZQLMPGwixb4tgmPWhUwbho0hFNvTK4jMyVB
X-Gm-Gg: AZFdTZegSCIORJv7Flrdo98WUCe5wdsrEZRBthdYQ18qwv9qr3xj1A8sQ4u8rwvbYEt
	/nl/ORT04NColLztp0WvD4kIrel2CiTvL8ypJg1VYSErWY18j9CAd3uVPkqsD6yrJEf8oU/GgX9
	raY1N8EaBtMffdpCm/k2vJ1cRC4Vgee+vsHjMEcAwFizM/4TK+0LN80vzEBRQzsCn5j3jzcHaP2
	iHXy9d6k1JmPrqzul2f1L1CS/RznZcwzczJ2oxENkldmomP3YeDGrvqlurcrJwr720DFvVPZcPO
	CWhc+XNLbWuW/mFg6JNj6badViBnXfxe5ZXDS8r9mFUXNQzD3EBGDPBI13C24sAfgdM6hYES84+
	uCwIq+KhhkpgNxm+FDS5Vi/gQCLCbEo2dUo4How97ikaXGn2H/tEXTeHsy736HCZXzq67l9uo5R
	Z3j4O5HcNlEuf51pkt01ofca6kFwxZy0wCzapSswMCtwvBeon1c0knjSAEwMq97n/wVK2UGzs3j
	8mAPGWBQTQIgb15GHXco7xDPTEzgRh1MCgY5hTllQyaPdqd8IsnLFF6Kfv23FhlylPoqf1fxkao
	moHzQzbssbe2YJMmQ6aoMMsIH3GfVoqPnIMxyzs64Fj7eY7iMsvNf5DXfxwkp+O0z4yTcLnqnFT
	VuxuxQxP8zgCzHA4SIuzaQaUS61B7rcWY7LQhFdIFOOy/Mtbk+QvfSds/6QHW22kJl/ful+vLw9
	Uq6vhf07Qy3fFSswcOjyjySUQs/wzeJXKebnUwkUGXuQ/Z5yu3u9a3segXOGJQsta3cwmvS6vpR
	gJId5BKGiMXCTNduphmZ6oGuK2zBcd4n3v/vH/Bwuku
X-Received: by 2002:a05:6808:23c2:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-57a0b34690bmr36084939b6e.36.1796059924721;
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm303355526d6.10.2026.11.30.09.32.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Eneas U de Queiroz <cotequeiroz@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	brgl@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13] crypto: qce - split the crypto driver into core and crypto parts
Date: Mon, 30 Nov 2026 12:32:03 -0500
Message-ID: <20261130173203.84058-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
References: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093206_530016_0C4A5BAC 
X-CRM114-Status: UNSURE (   7.06  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on an ASUS Zenbook A16 (Glymur), backported to 7.3.6, with
CRYPTO_DEV_QCE off: qce-core binds, the interconnect sync_state
completes, and s2idle still reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)

