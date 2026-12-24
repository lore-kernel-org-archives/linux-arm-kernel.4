Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB255606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yU0EwPmW;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JM0rhAO4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=; b=yU0EwPmWdfdRrJ
	Hkxlsc6CCndJjamdRCbPFjqWYdb1zyCFw7YbOkWFfsysRPi1xSOt9iY2aegKyK5sg/jppDREz7nYF
	upMu+uGBO/qNJPlUIfGkCuH3Z0fSjxfv/TRqlg99+WGLHPfgQ83aVndwR5VI4xJOQSia89WDTGNAs
	Kb+kM1s/9jyz7yq8sNp+wp8a31QnJtda1ktBzK4ow/ls5OEwEFQmfmHdVSh3QZ9WhLIcpYlsaQ5Rz
	vyouLOBbppx99Ra/3vgmdMUTSLauwrx9dIBNusZ/DdTDxZ1ByRCxmcJTfoVM5AEYrF9F68fQo8oJ4
	fcTAosu6SZqLb5yl/1zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZnJ-0000000EOb7-3EUb;
	Thu, 24 Dec 2026 03:47:09 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZnH-0000000EOaT-1hjo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:47:08 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-680b4b18441so270676d50.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798084025; cv=none;
        d=google.com; s=arc-20260327;
        b=iHjVXsMSvtEfFouDMWz6Cp1kDdfp9rZUuCXaTymX+4+xgUCzznsnlw2OkcMg+TgpQq
         gQUPK5012v5HU3n5pkC/BRmoFJDOZuQR0FwNueOF4oUV5HtuITt12br3a+IoyK5IEVN7
         4fkUOXkITE0ssrcZbZMYSb0KzZSeoXI7L0MZJTiQh46kRgcDr4jyaMl5W7JS8VcPHZy3
         7oqFkWg0mVHvIMWfOvzQL2SmqF+MSzJoCqOgxiJXfgI6uRrsg6e4bDHNu1+c/c4feUFv
         YY7E3BQ1xHFtEFy4qgMIm8djnTXiQ3ZeFpEYRjEzSKzcIP/MZFusErhUnL4ycN3KTbKv
         3X1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        fh=hkxxKfdmR0eZ5ombObo+mlWBiRhPo4tMyORWPY8iWTI=;
        b=DqvncuDVdsZo4bpsal/vwMkCsF3hvrLJYBRB9E519Lb9b05zcaaQAzQpi9JmSfcRg7
         LQxGPl8nrq73gkBnHpVHKXhx04Ja+zosRMsMLjM4CYQw2UY7zDeZx4jfArFfwwS67Mit
         uP3ntFWvhGic8Zmd6utrutWDn02EORaGNVoDtZIZXo8xKEGSJUnVCDVvdxg5iAsn8Kic
         TuKGj/VhbUOZLbgtEv0t+ol7AiSVwO45a75AW+Soqo0T8+KPF6qa0tiAMmxOGb94FyqB
         7ekVXyZ+w0sy8UB85udoczINFOHNmV7ccW12Im4G3zOOykb1yyjoNxMTReVIx3mOYghP
         oFOw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798084025; x=1798688825; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=JM0rhAO4d3KjapRg8jaBazNJ8QKyHTVpQGeMlDv0uqHPZDhXamt/SLUVmLT05Tl8+q
         3l0RW0Ggkri5o+VKaIfawzS8LtAftI4BcJweckn/U04GJUfwbXqpU/FTo3llr+abUs/D
         XzSBIemPwmhTl1Xq1ScQpbcXcvFy2usRegXqVB/LiYA6zwztYend58VTRA91HKgFt3Sz
         z4fHpSK9NOmywz0y12d9LQYPCUGaGjpxMX/9/d3b9cu6L6GDXBGs1dSBjaNHxgzVayoY
         Km6bFj7kYc4aBSti+9oaowDBv9yMqghjykthgwLe48AlEG/JxU8MC2PF1wahcfHDnA8F
         22Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084025; x=1798688825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=lI5u+QAaKL0XNLLiHF6/QzgHedEh7uxko2FV/ZX98kD+ovVDwjmSEuEndRxZKg4R/v
         xoFDiTZgv501HEpbR7UAfkZJaSEK8ZcZmiBiF/NRfhfF35Ag2WGUkqwr6jhYdGRqLFzB
         6om4Qy7Wz/1XOEGJtfqHlQa5mMt05vFYc5O+zxw0pNp64Jz7crf3cPMifFuujtkY2kk9
         PRP3MJLVG7n7vVSXZL6oZEvz3AY8lafI1Lj5//OjdPZZCQFotjaq29K8z/B1jYPvVaIF
         i1ffLSMSs4hZuuSO3F6Qj1bTV3HvWPwmiUo3vYyePvCNtiRMSX9pZOoYqlg7AJn5bk2k
         16/w==
X-Forwarded-Encrypted: i=1; AL+hErFCl0sY6MxBroBEzXjMR9kGaM0BGkMMugNQxaLuOwfjan1DZb8A4ORWt0E/gIqyGEav1c1JVtcfdaNDGsAqYTF6@lists.infradead.org
X-Gm-Message-State: AB4q+uHPQ97K3WgmqdqPPSIoCIiiCnmcbxWneiHuHVianbptcwpaHlKc
	1EiIkbRUIVMNC9Wck9kJ9RtlIbkMOXD8LNGm3WbnPCuXdIzWA3KVIVXxoi0BTPGaBnAbSbTjH5t
	83yPDIuP76sAmdjECv3XPzm41yseTFE4R3JrOK/tYWg==
X-Gm-Gg: AZFdTZePnpvefiPmQdqfjrbo/vNR3gt/eZ2mILVoQ6L4eFrxc6tRgHhrSoHcVjdk8nU
	yXs/CvIwnYK7w3fizAxTraqr9iDyumQZLdgmCQ1n8Dvmc6PCODDL59hHlY2tXugw+YwNwlLMD8J
	dJNTr6UlfK5LDdAgqCBzzFEQK/dHzdkLpzQnlkMQpXNivem0DImYo4lMbriuMXbktU9J9VybDEw
	pvjtdu2cReSz+GXGVY7QSv2cMmGxPOvCnxEfmErE815MYpKqAKVKZsKOpDahOR7acEdR4JgXSy8
	ub2NfYDmA5XQxzN1zMjmCYKe/2koQ0IeTrNMBROnANlFu57j8EcWPDdmdzwPZxKq7BPTEzcvS+9
	XBtflz4URlTW2Hf2vBNNyQKKHkJlukL0ETCv5FYyVeDQF3rFcQPzMB/UhNQ==
X-Received: by 2002:a05:690e:4411:b0:682:af8:b44d with SMTP id
 956f58d0204a3-6820eb81267mr3102328d50.5.1798084025632; Wed, 23 Dec 2026
 19:47:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
 <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
In-Reply-To: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
From: Erik Peterson <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:46:54 -0800
X-Gm-Features: Aa3M54pvYt3YBjdm4G7VfkqVu8NBhYVB-_M5zAOnvx56f3grjuoBZdlxP1ylV98
Message-ID: <CAOY-3nDXGzxZVAJDKKxk25P+XAvS5xi134M8qng27YhcqCYRQA@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_194707_455684_F4567F9A 
X-CRM114-Status: GOOD (  19.21  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 5:46=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> > Hi Dmitry,
> >
> > I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> > with next-20261221, your a3xx CP series v2, the GPU enabled in the
> > hammerhead DT, and some unrelated Nexus 5 fixes.
>
> Thanks for the test.
>
> >
> > Display works: the DSI panel comes up with fbcon and a Wayland
> > session, and it survives s2idle (with an mdp5 resume fix, sent
> > separately).
> >
> > The GPU works through its SMMU, but hangs under load. 30 second rounds
> > of glmark2-es2-wayland at 800x600:
> >
> >   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
> >   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
> >   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> >
> > The GPU SMMU reported faults on two occasions, each followed by a hang
> > 3 to 5 s later. The first one:
> >
> >   [ 1142.074228] *** fault: iova=3D         6fefc00, flags=3D0
> >   [ 1142.074285] *** fault: iova=3D         6df9640, flags=3D0
> >   [ 1144.944635] hangcheck detected gpu lockup rb 0!
>
> Please make sure that you use the latest Mesa, there have been several
> important fixes for a3xx in the last few months.

The runs in the table used Mesa 26.3.2. One correction: in longer runs
most of the SMMU faults came about 1 s after a hang recovery, not before
the hang, so they may be a result of it and not the cause.

Thank you,
Erik Peterson

