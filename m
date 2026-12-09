Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD1B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WVEVLinQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+Az5Cwb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=; b=WVEVLinQnYgV/K
	4OdFnCFMsRTahc/S0ZjqO1ruZGJYdkTB8WjyPQ7JcMFqIXESOoIFB6Sm8TRLDIBUq0dDsC5To6I9/
	nrQp1A9dVeqSdYwT0J1s+pmh/QHJvHQnxbK4A9Sm1hYYlLb8RTjN4gZcRmh29+SBktKmktqEkK7Cx
	C0C1BR0Ic8Nwp0dRHAixmPDfILtT3bgcj+NE1drUYjy9Hbq1TBgfW1LoY3VXx9MvpP3ZVci7nqCiH
	CGJepTbDklXGlXq/JfYkBuEOhlvng26rUhy8THnLiyuGDf3tIwZdgbSV3nsWaCqF4UZe/RTJ2kNW+
	NBwaIZ3OhraAjWJdkbzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCV9-0000000B9Qk-2eU0;
	Wed, 09 Dec 2026 07:54:11 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCV5-0000000B9Ps-0Rj5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:54:09 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-387486ad5abso1224448eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802846; x=1797407646; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=J+Az5CwbX0Y27sOA49ur/0T8ZeHWQHAs3bru0NlPYuh42F6Y5Fz4ZwAz+JZ5yh5ZuX
         0HfD6lK/zYuSCCyNB7R9U3I3mcboOES2fctkPOXY1CcUowVOx+UbZQIEjjddrBVzSGkZ
         DcxQDoYhxQCDJil8OseWTrsRGS6XaYNFuzXWRSn6yyHFZyYaWQrZMHkcQxOOH319Kb2r
         0arjGo+iIJk2bJDoVRfmvfUz1juvwpACYf4v8jtNDf6u3eUU95qpy4uHaiEr8mRy9ONZ
         fNIdcRGIkfKqR3hbajZjCxe6gPn1D7jgk7sKm0LHIuuveHdq5vpTD1DXPyprrPkSUWin
         xanQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802846; x=1797407646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=ya8KFTuCTQs2zHMDXq7cqR7cBWrFFQSUv+V5P755Vw0UquR2q+bby6H3TuBm+ed4eK
         R25xD3tl2Sn9dp4l4IKFcQdUP02ieSu4ljZml+BiOhG1jScKMYgn5r1lu139R6jd8mgM
         rFhWgYDwezyqSrld6sQU46SswRSuuN5WWUxoNeBt7WvtRaSabbWNgOzeXW8odN8Y3Tj7
         2DFwU6NnZ3REY+pMk8QpDidkNSzC9RGlU+/gdIP6+t9ltXY8D1s3KSeIom9F5ktRHj11
         0QN5t1pywjNEyvPD/OMeQ1qTzj8cIq9O19xbGC0GtU9BprnP8HF25iB0Lj7GB34G4CV3
         YK1A==
X-Forwarded-Encrypted: i=1; AL+hErEuyrRfilPuJWnWSdtSc/EJjrsckicHFezjp46hqIbCZWIN5icksO93+JsC7/LrlBWL3PHNJqqv2rqG32Gb6CHP@lists.infradead.org
X-Gm-Message-State: APuU4Z+S8aNXFOhYTPdqm2JOfyaUQx/TXGtg60nIhjB/2pXJO0V3bWDp
	ySfZ9vPyRYS1nsGrIpd+ryDeJgsdMqSKHdARHCynx8hhocKVUr+tmbcl
X-Gm-Gg: AZFdTZcHZssdMVPB5WPStgYs3jNvtkuPUI5H67pX03HjrK+2Lz7BTiQ//7u6ndOknaj
	one3Ndged+NvpVzrF8oLv4rN0o2l2H7ruM32ZeLpgZLhsuyq1cR8EZ88I1MjcFYfl3PUxmGMr2k
	MXqHGweLJt86G9WoUXREwbO3kWnKZWjn3z8V7Z2BNl+cYNx2jshmw+djnv/tPeYbba/Ms9xMoTZ
	KG074XBXwQ4sJK1pA0WoEs8vwyEgGCsViHB9QErDwL/pfOCVYub7GkQw5v1q71w3u1B0qeVLIRj
	4nYF92UVPRRg7uYbN9IxByVOhyvAjUhPC+ZpijV2YEKe9K4+W2HJ+AngOD6p2k/9zQeqmpaJewg
	LNzijrW0mhY6xSLX+5fZUk973D6P3HYp2P+XybrTwOG+9TUDU4f7XA4dys2fNOStEoGti7QD+SE
	+5+KbgVN0fK8fmOYRZq2M5Lj/tYUKuhSZfnUQdMaV8wEQenA2BD5EXgH2D5jhdgo+Gq1bWlJ72S
	OxMFnaEm2m6OVh4v2F5uHgJmlKldu+WLvDk7uNaO5lrYdlWl2zI2o/hEJniVdOWAZK4FE1FWWs4
	wEBvXUVsNcXOnj7NOJZbAjk7p144OGWo63CMUSmevK06VhR8T2zXhotcETZ3nWTByaea8gzxnyo
	=
X-Received: by 2002:a05:7022:3f0e:b0:1b5:f27a:da42 with SMTP id a92af1059eb24-1b5fe8350a3mr1705447c88.14.1796802846222;
        Tue, 08 Dec 2026 23:54:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm5136082c88.9.2026.12.08.23.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Wed,  9 Dec 2026 07:53:44 +0000
Message-ID: <20261209075347.1336619-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-2-weihong.guan@gmail.com> <c649bd74-06eb-43bf-a704-1d5f23bd3bee@kernel.org> <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235407_141749_CD16F60F 
X-CRM114-Status: UNSURE (   9.31  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 07:55, Krzysztof Kozlowski wrote:
> On 09/12/2026 07:54, Krzysztof Kozlowski wrote:
>> Please drop the tag, this did not happen. In the future, please add only
>> applicable tags.
>
> And to clarify - this was completely fake stuff:
> https://lore.kernel.org/all/20260804083856.11447-1-vlad@zlab.su/

Sorry, my mistake: I carried it over from v3 without checking it. It
will be gone in v5.

Thanks,
Weihong

