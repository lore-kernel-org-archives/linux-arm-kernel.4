Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4DA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HBiaRd2f;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=mWTmkuLK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=; b=HBiaRd2fmxX6qzt0E1CfnA8XY4
	gRbWS2V0Myw2ejjNQzJU6+0jWfCNVrsl5vv331E4m2S7yfpeJrDbJAwhqG/5nx4oKuplSA2mixJBO
	ZJm+RuAjuomow3IuZtHhZ9BighQBhA6lc6lTCScYQRb62ry29S0rONELMXcoV0VKOI44o+/seJenL
	JCLw7iKsh18XdUEbauhRSeg6Gdn7z2CDuTSDXQ7NACdLiHlNlVFG+dqlQoJLP78mmMvxf64hSRltn
	DNnlU/fBGyLbur87YYjNe7MfV2IG0IkfErLJWGpilQRNKGxr4vfYwcvZfcPRX/RuWvYWRohjYa6N/
	eFHKpXHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFSg-00000006a5K-1xG5;
	Tue, 01 Dec 2026 04:27:26 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFSI-00000006ZhP-0bGw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 04:27:08 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8253197b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=mWTmkuLKrWHAYjVakiyF1TjFUv1gfgVXop28Q0UMyNhBpqsvZlRXaHESO/LSvO1A5N
         1vSokAIy4sJEkSevFc+16IGjl7JkkZhIM/AkGAr2JXjao6ymHbn+wZYX4WIo1iKrJvN6
         WAHhivEMhND4xYgImug7UCtHPe3o69e/1BIdkb6/MMQuRkulCcsPuhEFeuD0kQtyHJCh
         /Gp8fYfannDTXeCEoSXxDNCE16nfuZiFn+5rD0gn+EJHu4uiysExPoV/8Mgwk3Lx2Xj4
         mDV379lQ21VVvHsfAR4d1QnimyjR3Ve+DQxYkwptE7EqKbxLPIADhTFSOlD29EWAtDHX
         gvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=sqDmJDP83IvsM0Uo9CUxg5FUzMx8VcL8LAuK4pvERd2ZPzwpv7+rJGPMKEGoiN9X0A
         ff6JiGaDdi4a2AauxDK5P8O3t7I++/qQLxY0YVY9UTMlveAjzjdijo1AMEYuIfaT+6jK
         Eo9H9jZ1IXkZkkYmWDkxkJxh+zBvnWx1uUso1H/4mDCM4Afwdwdb452LNS/O22OKkQlP
         92H1eUIcTR5XUTrIA8RNTUgK31DaJPh3gdOMBDs/rU++df2biCuzpOMltDnOLHkt1VaZ
         KAsfoWJmVsPIKqqtQVmS2jhLcdWFwAJ+a6El0dzt/GQChmNzxz0+fWsBDT0x8oalpisx
         YEkw==
X-Forwarded-Encrypted: i=1; AL+hErHHIUyZatY7FPFQkLCoQlwkMfXCj3/gAESgzLVsjQAva5geYcNP4QaGB3KW6B7hzqea89m6/576zqL1DRQONOUN@lists.infradead.org
X-Gm-Message-State: APuU4Z9MjSEjtCQxGXd16K49jHpvAnHXjIOLEVj6/udWbh/iv0/+AK61
	+9GGg1LjkZRc8bu2XWwM3CD1rZ1Nvt/5QpX5L68Hv0/9hhwFJeRGLiw0PFGYLywy/iY=
X-Gm-Gg: AZFdTZfiRyz1ITyRQ8eAn+J/AYx/SWmHiyfv7bWrFxrs32t6cWEpHnBa9lHh3zkgdFM
	tFUmZKEva7ex8y3QItbtg4SIFj1vR47lfkQ38IWlJa6PCvonMIT+hWOd6NOQeLyGR5QdbwXGGOK
	pdKwmzFncQzDpLq3E1Y+AoxyGZfUN/REa1PvNLexws4HoXMQnrae23Db+NJV9Nz82Gs3K6lh59O
	PiDozA66yao30IbpL7bu2YvbRGiZDonMgY0pf6VIJdVQIwRIgeRK9edYnwBOkg0+B3NCiDtEZKY
	TbLvwmUrSpnjrdPuFWn06hvh65a+QNpv4W/8DQ/Dm3CzwhHMHkEei3HNY//pMPMkM+nybpwxoOO
	26GEfUOuvEQTxvnN10WL2ySyMOFjoE/HBMoUE8Q5p/wOpe+2iv2E8/AV8uRHAuHXzAh+WlX2hyd
	zmpff253jtgoLvLbxXAkzBtPoFwPoonoKzo7qhvqm9l75vW9/E+9+y6ZIcIwWV9yKxpjXMRNoop
	a8z9XbLH8MtmIErjKQf9Ls5qKzO46A1hf9R90PhJUiYREbYWfCB/vIoj3PF4vKdWEO13jNAzblT
	fy+d3ay3IKur0b3DwIv0YDTzoyzIXSJPSKG1Ke2YZFNEX4pbTmW5+xqwcbKV1iEQSsR04Mo=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_202702_223902_E623FD88 
X-CRM114-Status: UNSURE (   9.49  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin

