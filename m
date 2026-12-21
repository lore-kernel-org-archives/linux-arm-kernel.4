Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ACE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTDsIa08;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDDzta9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=; b=jTDsIa08Jit0AR2Rqlkl2jlnmg
	YneFs3Ywf/TdUW+ciI54cdqNiy34YDr270IsGVaJEqaFFtfW09khmSSsR2k67c/CqzuRekfJu3c91
	8rBBqRIR83akIo++V5yNm41oFGQUs9VSVRtxr4ld4Q/HK/kyE4vQBI9JXMEti7TCBgyuBtERbKFfG
	vIB3jUs9ewDC9p5XpvlOHDb+M8aIjJ6i6PwF44JdcbNz6z5WcmIGdorvuFowEx3gO7PrzvDr/PNVn
	qwcSUxIXgzTj77e3QJa8L0BmP7Z+f+RvO9JikxIHMG32lb5W2fw8wNatlVF1lJtwlGuN9dtBgzsEm
	cfPAXNWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfciM-000000080hG-1Lhm;
	Mon, 21 Dec 2026 12:42:06 +0000
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfciJ-000000080gV-3UYq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:42:05 +0000
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-9247fef930aso2015396d6.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856922; cv=none;
        d=google.com; s=arc-20260327;
        b=Uq2XuMmKTdVQqa7NrqAF2shXt/G+C3cpxAS2GWkQFfCpouEJZzhzCNQ9VJwgV4dNU6
         mpUeSGIpB0w786u0lMEfloTHQqT5oqJBxAYppZ6COSQvNdf2TIPyJrmpL/ePvQ6UoxAi
         HIoMOr+PTccn3kpF8OLmT1tH512QzCZTESlt5jpN1sGwG5Y9SDczoOzh+lJ3VPV2gCj1
         Nw8IyYlQBfovP+p2kRNJ8Ud3L6jJEAY+NUpBGlD0fwqiIFXDbOHq3fjk8V3zlsWwFy42
         hkzI8Eiq2bS9lxkMN/npLlcP+AN2pcCrKiPW3Se9zL/s3jrqisgSw0tIOCLYbN27BFR6
         DzrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        fh=6F0tmj+LQe5+4rLOsvypKiNkBE7CPggzTTQ2vQUdUbo=;
        b=UYLf0xteOG92ueIBtiwrjzUF0+xiCKNITB9egJCdEfhls+X+ckHQeiO7Nv+dm/qO8f
         +RvOZPPI8nkdvdVB0SJBnNphvuqF6uSn0qPaWS85aAJeJxaBofoohS1TqzY0k9c5rz7b
         tjlzJW3nr3eUPB3Se2ingjx+gnhpxBk4/5KbL8rFQGem1P/ksB0CEyCJDTsNHg0tQdMI
         lYia5kdSLE+inrxNmGYBVxrUrY1VdwRhrXLN7NavQ5QR8CkN3gQ3YcYVai1g79WEkhYX
         CZuaQ1BF7VxJf0mc0BYeQg8jX+G3VPd+YSDTuu0g0XXr9DTWNS/lY6MB4HjpoZWkbyQh
         d9Pw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856922; x=1798461722; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=tDDzta9vabbONhQjlSnSFWTikCo7ywamNFoqp5+LXbDAxD8M5tCTAy2hLMBIyA6NH0
         t1T/qgrfzH8yToPuuPQ3VA2OSErk2A000WeSMBBLatOUuZ5Ac5XIceQeIwM3vMgAvjEt
         E4VQ4P3jAo1j4hCBuKSJ2JPCrVkTNcnVruKPk/YkSUfEjwAXdJEmiqyrvazaO6XFsJ8o
         wHdkFIobQFpWyz0RfIB0l81U4dlXSReHOawoGPhforN8pumd9gBDZBvKk8cgyvDBOv+k
         nabUrs8wFuN9p5l6VRMS7RFidGNq7Iabo5CED3xor9IQJZCF1WyhHG/6UrJQjuQK36pY
         9K4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856922; x=1798461722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=oqVnzMG/PmsJ2trVk0kiR5gsaWrZzMjDWHYYlN1VSXqsXw6hW3/jryvYFrlzehOaVj
         5aY0jYBQXQJbB59N8+FLdwtIiJ1+3jq+8dN1xW5zqx6XGHFR6uOe0w6pDin48r/qD2G6
         Lwpt0Xzbju5K3CE/EArKpthSQi0W6sEsl/k7WFrwfxVis8k+NXlwIAO+Y9f3QPy8C8A6
         aHLs8Tba1K3Xrou+PZZwzx/7ms747yuWCwM2vNp3Mqutem4K1q+BW6FecVjT8+WDR78Q
         Oak/DR6e4+fKQoh4jvtkO4qo7dpUL9GpulwnVkkCJJbz+0tsWHfQzZEWvFDZLlrCMhB8
         AEPw==
X-Forwarded-Encrypted: i=1; AL+hErGyBv8g/ptNWpudBm5RVTzJ4m1y5+nHOcwrbRkU0BYKZbs3vmCoeaP4TyMuHRm+Xle0yjnCLo3m/WJ9vpPYxSiS@lists.infradead.org
X-Gm-Message-State: AB4q+uG4Oa2lmBJl63I30RgQYvcLYsuJiCb9a2YDPJXcPXHr5Rot9BOS
	Hvb8nVau6Nlxs09UCB02UmjUxoJ2D2wFJDdjz25HR0mZjMsKl2qBd4HEEqKHQxN8r6bg7oxOVas
	OKOWb1/8sC1IbiB6kR3K3xK8k+V9BkpA=
X-Gm-Gg: AZFdTZf7AF2OtlDdqe50lO8hVUjGS6aTqP109H82tmWQllhiVi4X2OjA2drqltu3m4G
	j97o4Tu8CRjx6hYqJB1ssrd7D89qZ0E1aTiJZMIuHOkcF4uA5Z5fWhXmnOEuKQSSAtJiHlijdxB
	3yAlh6iUAdrnM1VvZre436TrcDt/xb4cwE9lvkrFWVVGWga4aP92WbTU0Hy9JWZxkeHUa1JbGpy
	/mKQYrddRfHtmoFSbDRH/v5G9yy/mQTvMHiO6VkL7hTqoHDHws2iV8Zqto1/PMNVaULMi/vOCcM
	rw3X4pv2HWZ58dBWq8plaaRNNC0YVFbBgRxnnWRNrWBYsm8FMLtIUjL8dGssLbMswUWM+UeaxSt
	3T72Jg69BYIO8xwT9jk9737fqGL8yR+9m+0QVcwkyXlF8Uf9eqaAAq8dZzSq5IoEpvUot3+59vR
	Pe+g==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr179632846d6.3.1797856922482; Mon, 21 Dec 2026
 04:42:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com> <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
In-Reply-To: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 18:11:51 +0530
X-Gm-Features: Aa3M54qfZDU95bcczBQjJb5ElaHNudHy83JnWBO97H1mJjPYDZE6MS-h2YCT6JY
Message-ID: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_044203_879176_D2BE4213 
X-CRM114-Status: UNSURE (   9.46  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jian, Jerome,

> So the two controllers cannot just share one set of clock data; sc2
> needs its own data while reusing the common code

Thanks, Jian, for comparing the two controllers. I'll keep separate
SC2 match data for both controllers and reuse the common clock
definitions where they match.

In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
of 100000. I'll use 2^17 for SC2 and check the system gates against
your list. I'll also drop the HDCP clocks from the SC2 table.

One detail I'd like to confirm: the SC2 vendor driver still lists an
HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
unused on SC2, or does it gate a different block?

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432

Thanks,
Mayank

