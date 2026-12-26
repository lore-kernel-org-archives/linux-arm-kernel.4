Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FAD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 07:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jO3q9u/8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFCjI4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=; b=jO3q9u/8aE6CwK
	jYy6yXjplI03QjJ11RcvRC9+K+BnpqY6nTnQgAlCFcdctXGeoCsiN37LRcE+9+1NIuUKixRZfovtO
	M8346ZyOeayV3Jsouy/ofBfoywUSIgM9uUjx7UtyQStMaqfePKxW3rDhxvJVXVR5VxIAGBqhtpxcx
	uN4HU+Hs/ghfl2lx+E4aSvfbyD+VXeWzCMPoewvwzbvo182N6L3yjntEQhiZxPPW6hf28Qd0lRcvT
	rzFwoV3dM72vkR+QEw2HtjxxgPBDrBwmB5KjmYoOs6/6DoApg7oLqD15s5/WSrHjO+kcjJtyEm9G/
	etFnogsROJY8Xg/UYQeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhM8Q-0000000H65I-1k32;
	Sat, 26 Dec 2026 07:24:10 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhM8L-0000000H64I-3spH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 07:24:08 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-560a9616537so22684381cf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 23:24:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269844; cv=none;
        d=google.com; s=arc-20260327;
        b=rY/bbnCjUqs/Sp+BdA2GT780kqK/RopFr5WMRyMeKJ92aUM5zPwwtId/ZvfIcH4p9v
         kgemb9Btpgx24EEES9Usbz3e+JzQXdkH1g+t0CYfC3HgUHINzAL5aDCnODoSjow1Gl00
         squCHNyiIvLp2v010kt9k5/5DqhxymBwxO56IZ8XynLMbGd3vfqkZ/q10zKzdwUoLDaP
         4AXwS1CbALxpdsaTMX5T5wliRRjWnuwowikB27A2161LgM+YXqEdkmIH6q+cELzg2S7r
         3vZYTq/qUEUWk+PsWMnFJ9dS+s2JAmhYz5UaGg7/XcjrS0+0Fh7lTdZhS6m3lKaNbZkO
         WOYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        fh=a0MGoN0QqLgn91YkPA/UARkMq0vML9mZinPfIs7CjU8=;
        b=cT2Aq2GXUplYYwwavKeBDLAC9ADxkkkKSj/LzrzMrNFN5vN507uvhj0875HF1vgJly
         dGgUHFLxJVDIdlnMYECrJmdJNkHqsnhgs01Zwf2ii0S/C1oTtx9Iit3UQfMkUkKYpKvn
         zxjO3X9gRNLWuvBPMcm9cWlNu8eQe5FEVf3tmRt5V2Db3I8as/mhUM/7HMX42u1Hj2iK
         RQwYGWrXXdclT7YVIdJcj7t3Uj4f5rIpCIG3oFVwVl9sRfgI84ThJHCGRDNlJx8zImNx
         473foC4zCnE2TjvowpdE6VofjqurtKIz3nzNR7KfHuRySKkdAi95YMfnU2rZztVFYNLU
         dlfw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269844; x=1798874644; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=KQFCjI4mNxoQY/FD/ZHUv6cKaqS15G4FLIUqGVNA27bMaHUh5D+UVrLs1LINoC9mOC
         9bq/8rVhMQtBah+7V6lHu2OXAeEFc3ye7ii4ReLU/1P9+/M0zWbN5mTdV6k8Z8TMY80I
         gYGv1y5aoSZNw0e4QX2Svaxr/dQlL2I5Njw3FV4KPsn3OwQQcdRLQIMOZLqFSEYL76bE
         NNdWhsXAVgOMABG+7g1ovZ78G/GpSHRNZkK+ikV2Bm+soMClOqnP3xetWG4Tg47RINhZ
         zVa2EwA2wCH87i/ZSeYY5dXZF5sEr4vNR9MsXFbHCcmfVVAqWJhwZLyNK88AvDwSy2/G
         frdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269844; x=1798874644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=AqfXnS4cP8sw/+q6wlyKGlfvBPfynr5a6soH84c2ypw7zsTRvfzB8LDVdEfU2K47gS
         nwGB6NYRLt4llR3Hw0y5tGlbwdFJqMpNFwjXZkX1K7WoPnzJybqq7/28qoALnWYxxH7q
         xU5xN/471lYH4mlFh0i/2SxuYnMwFJ3SkyUbdywBxsbinqQC2HWhFCuea8OMLRuKZW2H
         mYDxO9P53ZKi7Ex2dugC/TcP6Euulx3nmQiEu/brPUuxgMSXkDh6vAKkjQGVwrhgX4bH
         2AZRhoRFSn3rbg+hkG5R14BuvRWe6Ta7KJn39ZyLDNeLSskCeX5f3RfZe2vF3naq8/oH
         NgJQ==
X-Forwarded-Encrypted: i=1; AL+hErGn6ouA5l10oLMaDjclAzk5cgncLUM0QH23XwmAz9omYqtKpKitNdtjqE0U5IRaBIZAshT9UsXT4pqeh5/InX4E@lists.infradead.org
X-Gm-Message-State: AB4q+uEnYUD2u4Eu4Jr0uI26AdJp1Dj0KdNvfUlgUITLYGytaZoi4QD0
	ULNHSbIWr+Cf3fncPvLFPtJz1Ru6wN4L36aNgg0iXqE5AZIjj0lcNTxmQXUwP9b3OIxIESAxHTy
	HF7mcEBGwrkRmemtZIJ5WCf/IKJVHF5paE/FyC0U=
X-Gm-Gg: AZFdTZd1nyz7RpuwOTWVMgEQCv0y9wMNMrJ5nt4wToFaIR6HcVuPyJb2kqqcrxkRBt9
	tVHd+Jr3xygxM23TkJ00AJNxBiHI8bCbMhVVV85lFU1IKcy9kwDHpkh49FbVJ8zWHX7+4MhyrCn
	IsG8rDeyLXIXYdufe0zaLm7eZLgjz3060CEwLXDUq2StdQjK8rfGkOiin9ubr+4QXqVYl+XZJ1a
	+61vEcobx5ZIcIPgq/E5fDaHIhcIyN7YClBrQwUy1qxR9OqMGiQu/TyRHxiLJcvEO7CnPxq8WXo
	TOKQWOB4qUggB/sd8VlICLlJstwpY1YPzmDyREotG4dCsQOy84DAYaIM1z6ObE/GIoMhXKN5EJf
	i+GJQya6yk/mzCphrGR4edl6SiIMZwXPnSH5mWiY4+cDMCpoPXvapDF4VxTOGCp3KD12Q9Cdg08
	ID
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr38075201cf.26.1798269844087; Fri, 25 Dec 2026
 23:24:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 16:23:53 +0900
X-Gm-Features: Aa3M54oW9PCAsfXm4RYWj24cH45WGm1VE0QuJ_3j0rD-dFTYghaP4ROH8XhQ_90
Message-ID: <CAKr_iV40R02jCjzfU8JNe9uozKd6c+tJ9EK2RZh3MBsmvhGH_g@mail.gmail.com>
Subject: Re: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_232406_094861_7B8DAEB9 
X-CRM114-Status: UNSURE (   8.76  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 6:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Patch series [1] added support for the MT7629 TOPRGU reset controller,
> which made it incompatible with the mediatek,mt6589-wdt fallback
> compatible string.

The MT7629 TOPRGU reset lines are a superset of MT6589's.
I withdraw this series because it was due to my misunderstanding.
Sorry for the noise.

Best regards,
Akari

