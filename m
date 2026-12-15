Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6917606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dL8/cCd1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XtYdc86T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfRIk3Iw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=; b=dL8/cCd1TU3oJL
	wWeP7uhSVsDIeTxt65jNSSoB8O/Pf9mAQuowVQbBVLw+k8Pl7FY1sv0V731SrrPkGtN8lKQRFClGq
	5sWwFDLnooC1+vsPQgb48oaZXdBWio+jbHiJIAVO38UHqBP2M8htpVZwuNDDZWBH2kjhJmLE84uML
	kq4y0lTmx59xq6hviTpJWC/A2pu4BZMcxxlAVPgEf+MtzfL1PLzkn3OtsG0p89jtXgvrdjjxcRrLb
	66tb0oB+AKDGNN6/Z+DnZAUergwmmDZPd7UfzNyQxMrqIVVAOEg6Hy4TAy8UbfmHMPf/S3t50RdjW
	MNxF63zXbszL+Yr2P6DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4L-0000000BETk-309Z;
	Tue, 15 Dec 2026 17:12:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4A-0000000BEPh-2wnf
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 15 Dec 2026 17:12:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=; b=XtYdc86TCarv3R4lvFUt9I8CKN
	OmKaKiNoB0ZO1EOLi7kEZAwzlPk8Lo7Sh2fH9pijaozMcLD4H0beZYokHQY4zpBwiHufKt5K4JosJ
	+4cHVA+W9tDl7fp30/Mu8KGx5eIxocI9chl1QjJ+JwbRXzu2lLyz7/D347fp9TZWJ+/KYqK6yxPhk
	YRg6ypy47GRRElkpXkSorNqXYgPhetMXhHdGQJ52bv8S+Xorh6fXdzX10bDMQ+WWvxprl/iM4lvPc
	plEAVeOZU+hj3Op2/V7XXPBUuhtnd1FWKi5ZLLTZnIx+4cgtw1rIMxMgJ+J2ehy/Toq0E6mCEcep0
	5P600/RQ==;
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW42-00000005oEY-3Ey3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:11:53 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386d1859e1cso785183eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354683; x=1797959483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=dfRIk3IwFCjk5v1BLNGZJ8ROCStublwOPWq4RqvhwRS5NG6PtYvVlhRfRMBMQyjsyc
         h7pxkHrLilIqpA0rw6EE3KE0eLCgMowAAgXGre2OoxwOt1ir3IEi5CBg/nAvG3c3hEsF
         avtFrasUyPxdS4NZF/hpasRY68Bg1RKSCXcyxpIzwqgPoMTUEgvcgWoHLMWNJw/yiphK
         Mz/1eATFhtvyvdVemdXpATqdXzFBnmFQ0vD4qXsYn9UqrXGsbbWl4VMnesHwv/XTggev
         6k4Bulfk3akm2G3lgN3o4V6N8sCbMW++9706MxpQporbffD1a/3HdDf8Oml4Pj1Jp7v1
         Q/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354683; x=1797959483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=zn5mSB4HB4wYKL2IIIQF6UIuFv2id0dv3yxTuqt3Mnk+GzDRvD9Q1K7XhyZPidVSJU
         gQJJqf+EVmfMhs6yD5GW91iUka7jbnKfIpDTxds2xLZ768GG447cBHn5htJI2OwtptE4
         FU8hDWnT48cOT+RVHmSrBBs7lBi/vO7IjukBBZQOrHTn9pUmy574GnLIEhMvlwZKM74i
         4fDTvTUb7FSUtux73nRi98SgnClMOUuF43jo17Wn80xQRtpUfKV/WeVaMluyp6qx0mXx
         axt5jHz8ELEIy3s2N139igiqObM82sdyTk+L6buaXi31jiaxZGttUvn2HsM3wGqPqZEX
         7cXg==
X-Forwarded-Encrypted: i=1; AL+hErE95fNIvQUkcIe+TqnxoblB/E9YiMsXPVWeMHQokfGqzr1nr+jcKhu8FI/JiYk6QzIuJrqQDpD0YYN2tEhKuJWf@lists.infradead.org
X-Gm-Message-State: AB4q+uG69XVlbYw7tG4aQSwIgwo8w7eqwoUVyj+r0lQytwh3yay21NCv
	Tpd6kLog9w9HqakDbNHSu3PUJYbxPCNBP0k4vaVFYSgm7ayAVcjei7Vc
X-Gm-Gg: AZFdTZc/TvD/M1xVoWH/BPOz1zJEUENJfhtFloBLy3p++oOxl4Y2gzT3Pdave0d/ZVp
	jcqxlzk93KHZ/IrrEO2RamP+cVlv0JS3AvlTdkjKcW3YvruX44p17gWFIjXSi/hmS+p6c/FAlP5
	XDAf/FVW/TCrTMUoADnOtqjcusdswef5q7sCMAzuemzv8yf0MrnELiTgbg5ShJ4DTWAVbneUfDU
	rnYicIAY4ZHeWXRi4wXv12mNCErqWvjzduelTAP2R1VntD9RuW7+IgT4DBZinrMnODMlIuw6+gf
	mlO1QOJKnclGjL2mPA/cpKN17GMT+Xpn7OdQz4je4mAONve6QD7RhW+eYwG+r8MX4aDZLkm/VKB
	++hsr22FqGs3YXJ4fP5v2cu6NzW96ls2znsJRh/svA0jIroRrWTmk+tz2MizSyXglSaRGcVFOMT
	p4FvARkzovLR7Ukm5p+/RVoQcbwSPCiXc8yezvv8NMes3azCmlsAGs5nYaEziNbg2Fl8G5tQZ2N
	mjhjJYiERQ2GSSe2Gh5AP+t/3zLUTOUGZhl1kLBwqHpz0E1aamJKDPrdFVf6Slrhk/TU1t6TyHV
	pz1SCC8cojn4rhJViQ251szKcEshBTazrjYYdU6Bu2lgCCQeDDL+Cbj06q98Ls4sVCDEUiENy1Z
	E
X-Received: by 2002:a05:7301:4705:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a3ea82985mr3037831eec.1.1797354683011;
        Tue, 15 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: verisilicon: leave room for the JPEG header and one stream burst
Date: Tue, 15 Dec 2026 17:10:49 +0000
Message-ID: <20261215171051.2074901-6-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171151_919452_F9FC821C 
X-CRM114-Status: GOOD (  11.52  )
X-Spam-Score: -0.2 (/)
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

On Tue, Nov 24, 2026 at 04:40:19PM +0300, Sergei Khomenkov wrote:
> Add a minimum plane size to struct hantro_fmt, set it to header_size +
> 64 in the JPEG encoder formats of the Rockchip and STM32MP25 variants,
> and raise a smaller coded sizeimage to it in hantro_try_fmt().

Hi Sergei,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, then
your v3 and Arun Iyengar's "Fix the JPEG encoder format handling" v3): a
sizeimage of 100, 600 and 700 reads back 688, 688 and 700. Three jobs
into the 688-byte plane ended empty, with no fault.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

