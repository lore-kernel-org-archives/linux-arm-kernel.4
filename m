Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCAC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q8thnL5F;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pPWqNKVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=; b=Q8thnL5FIPZeZr
	7gwuEsIGJTLNflgpeOmfVoO9Z+RKYCw9Er/J6GUaH8yed5cUKIBJ4pGWjfJ08godVUFDHa2SYMhdQ
	U8i/RGgDdA31giFGYQJLeEHLQJ/kSEXLzyT5C07d5cqHh7IR6P3JA+RIuwxPNtcHdErBz3ov6Cp+8
	stbYe8tjhszsSs9reaGZhCAPfziWqeYdrw6/+nOatQGKSPJOcrV7F7qcAXLuMSvcQPHchyNjDNWlU
	MlGypThAxqItHwxbc2zE30M3sS3JjY0zh+Oy562TXP4yceoO+x+UxUrEfn95LJKmdHh7wp/ZgXDkM
	tDrc3l7jBT4KKUsGwbpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxW-0000000FtDP-44To;
	Thu, 03 Dec 2026 19:59:15 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxC-0000000Fsge-3Nzc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:57 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4d26094beso1577827b3.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327933; x=1796932733; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
        b=pPWqNKVODFdrUAbXose5VwbDju9QMwPsFCaliIWr5WsTbXrjjgbhLPCTteuK5iCU7W
         tp3di/5NSSt4/ND6zJf+rBv/ADDNY6Z74HADCCs1r+CFtExmh6pkb85TfcploYM3eiUO
         73x/CJfpn1+dVMBNiySeip8zMTEY7s99yheZWi8IRWqktQaZkGyPEApaBGTKRSGZhc4+
         QsccOFOuiiNFTxBvA7X/0+MjrrcFroXbBaQIaWSdDta241xHK3VWPONo93r47tqozsvr
         jKdssRk/is0BdN8d4wOf26It8oAAAPKeD4mdhB5SEiHp0wUlTrU9L4WFF748y84mclZY
         kmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327933; x=1796932733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
        b=AyZE8BPptnlsYQy74qfqHp17j5DSpzy1Xa1PCM+eLIM8a+4hhwo/ZuhyKaCbf3eMQm
         JLuHwxpXZNTRobqAC3jzqGYctB5XxV0kZOjatF2teyW2BWt1xGwtPA+kg+QeTZr0RZNg
         HJyLvan2lO6Aqcrntm8utIZD7LB5XZkjIE97yhAkkOcILoAb3Cy0UpF173zFJflms+z0
         QoXL6wItRGYKrEecRsTXNrzzCbDRI4IZF7cFg//r0KmhlhcSCQRy2OSz4XogwJhj1xSt
         L6wsM4nerUi+v1apzgk0hNyuOiA+Bam96v23pyD25HA5n8p1iN3bZZL18w8MBoQzmIPt
         j/ug==
X-Forwarded-Encrypted: i=1; AL+hErFAkrfD21oTcH+2sd3aur6MLyeOxA2Jyc7Zj6c2+SRTFQow+N7bCjV83bi6P1irIx3Dyn+EpM7e6KPo3nGXV4vx@lists.infradead.org
X-Gm-Message-State: APuU4Z8COZWQvEBe9iptGEmcdSFYmrKTZaPXxAguLxKvnO6gV6YXjSH4
	aQEw4VlulYL951QZXahtWBfDehK3DAk07bsX22IL5LAxHfRnh2cBtIbDWmAbu5F/OzY=
X-Gm-Gg: AZFdTZcpPBU29ArIzkAaFnh7QUNaFGHpMnY5GGrTR6xjzYA+pto2fTQcz1EaX6H8ePp
	2JG3Spu7Wp7IvI2IJkoZqIu7IiV5G/q2p7eX66ooD3pLrW7gUKUJANGc4eQ4Ftlr7cFCuo7BSmm
	oJkIGHh0gYNaI7wkFg0Zm+0Aah5KE3IWTKJ3PT3bdZgoHC0bidujLV/vs9bqaiUx3blyDg2MJOa
	u1KPRdwvGvWZ2Fv1lL5ECQpWRq3Q8vx+HXR4Dir0OsvccgFpytbU3H/OeoEzm/FO/CfqrQsmIHn
	+HTbit6cjcI32SlnxBevSkWXdcpO1330QsCSGJRBtSk/LmGUfTcoUx3g5KalYCiw4alo63TRdqG
	WH6wo+jj3e9GaeUJ4GUZ0K5QT1X4nqt1jUIwqbipoSxparasjIgmi8z6Seu1geUpVLPq3xU5mM8
	JUXw0d9VtgP1KddPqikqc/lF9cQmtaXszcPKPavT6bk+Mqw6EgzhfvY6Z4dUQrOe9jACOnp6jO3
	6BXW5ewXRTcWOFcgbEXw3SXvK7RBxnZtgCbOeYcGK+pXG8DWpr70cx+hJ1zbIITb2ALQAUoLSi5
	baY1psPh3vW48cXIXv0wxF1i27r1e3FbQtbRN0EfkmYrVBXGHP3uAaxT++4nRaY5RWv0RmRY5wP
	JDsZKUEL4rJIWSnwVexQR0+bRmBI=
X-Received: by 2002:a05:690c:6512:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b5204dd9bbmr249705797b3.41.1796327933624;
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202dd36dsm174215667b3.26.2026.12.03.11.58.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Message-ID: <734f3ab8-9569-4cac-8ea0-d33edd9e6af3@baylibre.com>
Date: Thu, 3 Dec 2026 20:58:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115855_102615_B86BC4DD 
X-CRM114-Status: UNSURE (   5.91  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 03/12/2026 à 20:38, Neil Armstrong a écrit :
> Please rebase on drm-misc-next
>
> Neil 

ops sorry i send v3


Guillaume


