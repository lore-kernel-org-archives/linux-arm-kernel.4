Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMJ565hd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGwOKo4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=; b=DMJ565hdjHwaNzc3Ru8F28wziI
	3OtROdIwM8HDT/+OVFe6XvxXO3IVUmu54Q/BlN6lRjGBQzwyT0SxbVACI0ATnwaww7IAWxcdoIicP
	5JCv7rUqAaU397TbPmsL37aRX3r3zjxaWR+iFdD8m8VXYhkXKdELLTX5fSRM3R3zfkTOqoMQaUXsA
	TuMx8SnM8lqaD8TzjID7Rs2vtUoy5ekJD9I79tJQGk7Z3eX9kffd4aNavf+/jm1qGdGIyNOo8gAv8
	447c9f9saOByRZIJnqVhJfTMCxFtqIhNCLsahf261lL/PxMO9l0nBsjjgGVO372YADcndOPT4I6q9
	Qh7ow1QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidp-0000000CjGy-1Erl;
	Wed, 16 Dec 2026 06:37:33 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidm-0000000CjEJ-0Tpf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:31 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so10460665e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403048; x=1798007848; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=fGwOKo4JtG1x6hMd2OkMm10SYaA73mfouc6dSUp83Icr1jJZkaYOV1YPVwf0hwCxnQ
         jQPsB7cqS4wQFBjKPw15jS+Y1srEMh8oSBYTSmAVBhQIGqh8Czw/dk4Lzuit0Ko+MeIT
         FPNtz6jic4aUNUMnyA0Xeb+n0A/vcsq62w3npdJAg1w2cTMRSEk/zw8ZPqWz8g4w7ynO
         QHnHoPYCODakOt2hL4WjJ9kz9sAirHvOath7oyaDXOh6+CLrSEGOOwQB+QVf8Vg/6HTo
         Nxp5wF97JgvYXDUYQbJmD4Ko0PTgg65qNVygMkawgQxn3580bzluu+fcvgo1cA0NFM0j
         dBIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403048; x=1798007848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=ydcPfeqvhZHlEn+ItQtLnj5YwS/ZTQcrqddf9zFscXRvFD/zkuUactoj52T6ZY2awo
         wVRwdahTDPIw1XO4oRaO038too918wzBCURRBYwrj4zCpu+xRRS6jrolqJJaHzywjINO
         6LQNfUhdpqEimQfsZQW2IbJpvzQPEhO0O6ir6zv/xmhc+ofiVa8Qt34r9arHRORWT9I7
         b89GbEP+bxoP8FXppl3QBvf45lAvRcA8X1kSyR6FeKmlfgMYBH/heRgIv/869tMjamIm
         KAz46zeOWl3hSKLUVAaTmJYpCvh14Mp5+cT5pW5e+cH9hhjUvj7Z/FyixpxfQO2XADmh
         dKWg==
X-Forwarded-Encrypted: i=1; AL+hErHf+p4vhdV7n4bvkuMPUQp6JvXL9mXc7CI7NXX92Wa1j7f6gYBmgxVXefgbmwdlJwVDswjUMqpvV2gRPoIsc538@lists.infradead.org
X-Gm-Message-State: AB4q+uFGEftaQD4yGERFnrfF/pOKgCFaStZDvdBJx0cAzmGsJ0JHa+Wx
	lskIVaQScn3dibPszKLdSecBN6k6HqPz+P1PcqqQjKAV1t3PSQJSDOlZ
X-Gm-Gg: AZFdTZfQB94Z+IvAyRNT+piOrrCR2lpX0AdozpAPnxDxb+3LAnJXG3u605ty6J9rJUE
	2auAxThvyfBenZaRvujBRMP1+xrLdGaVqjDvDZyf3UjupgDFp3rEuSkYeOSvMcR8SQCPHiC4op3
	xeH5T1RlnThF63DWQilovajW2khOH74Wr48SxehjI6QLkvbhgLoC/FqwPpLlxg306wIhJkkAr/C
	TbNTpYNMDWvICwtw7oUKRwILr4gQiNt7C7++RaQ6LWRE62htdByivSFaJ2I0loexSO1ZnnjN6H7
	n0OL5pb5/9++GXl1VAr2k5YXB423yZTMNwQGh9C/1SnHOkvfSXSRL9awxZiFvndaL/LLFbS2lBC
	p+BddTMpaf4lZKzp86aiD0JyMWwXq5Ed+RnsP4s+8izHqvtpDeLh9oQVQxbchhSFeFEQtB/hdtX
	eWj3yqSF6CM5E2vWlV2Jqi2PdNeSTNEGZZBzVSyVzA2F0AADM5X/oOxuShNJy/lgMavu1PBoEaL
	Mz2KMmCvh6zFpIqmezGHIzEjsXYDQi7dgEGoNLbzN1Hcy2qcS1az0F67MN0mv+HAj+SkG1dwfPY
	9meDDT8Q55TjRt8ll5FwM8kGJN4hD18XV26oU9i/CZJTgY2TFW4tTQoTN6v9fGTIDGbILqALRaq
	JYxXiHHhZJ44NPyx2dJSO88eOM+L5k6q+R4D8/PPPiRYq8tduTtTGKzA=
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr22603215e9.23.1797403048164;
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:26 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: airoha: npu: add OPP table
Date: Wed, 16 Dec 2026 07:37:10 +0100
Message-ID: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223730_222194_222E9B50 
X-CRM114-Status: UNSURE (   9.42  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  5 ++
 drivers/net/ethernet/airoha/airoha_npu.c      | 60 ++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 67 insertions(+), 1 deletion(-)

-- 
2.55.0


