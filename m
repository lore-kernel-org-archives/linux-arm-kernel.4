Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78A4606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMPd1w5Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfNldhOw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=; b=OMPd1w5Q3RVIsB
	GSqa2w/Cyod7wnkjkSp44Z2DOp4+fKwFhhVR1D3lJfvz6Hz9j1Kp7Y+Qw27nPNkQIH3LX/ev9FtMp
	CnkGJu/XuBQrL7E772DuyhqXDk5WTZuqZbSzwj++FzP0PlSM+OWFTbywTKg5FCHxWVyptjlMgvGPw
	W3ruT8VTv7p0UrxNxpyIHE16C1MVzTcYVnqgd46HXmNyBw9rVSuI3ne5YxGQpT5SDp1/WhNUDU5uD
	pkwLP7f+tyO4BR2CCysZTJNnEyDVmeAQ7TJZayKwq22AVaUv6B/TYovNzNp0iql3Nar+KAr0qWZIR
	v5ebjsNwmp0a+bFjNYMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghxT-0000000F53U-3rs4;
	Thu, 24 Dec 2026 12:30:11 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghxQ-0000000F52A-0kmG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:30:09 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1718961f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 04:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115406; x=1798720206; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=BfNldhOwKWqVRYmeV8fTUx7p9p4MT/nDYDpvFgL+B1aZ0N1Pt9+T7iNZg/V7jJAjDw
         XO2x1276IP50HG2/syf928G08Qm2mKjxYzbrR+qLqiFm2eAMedheY3DMTjQKyNs8CGSD
         6kJtK6msIY1a3Gxgbm+FtV2Y+elQsdeyYsGU+tgmn8vN/ysk+XNo/7bOCpWgl5zKPYDp
         wlb17CCEFmCS8IulZGppqAxgFMe70P9Kfp7ntaWNgIi8PCFLCj5eecrJDVnPAc9jVjfk
         WxihFzX7QFPHtTb9C6zpgqSxImXpYGWG/RzB0/vFuYk2BzoixAEkxFgHa5Fs4B8O/DHl
         F7Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115406; x=1798720206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7M0w/XWtMAX+I57gz9CCihB8N8a6tiUdeMj00EnDHA=;
        b=UWZtbuinDVb4VfC4e7eozjEQ5xMAWLzBUpqgVNF9TGV4cBbaVisF542PhgTJsOqNpb
         69Ap6eNZk/jLeXEEWD7FhwSRf/tVoyGfV6nu/7fkvzD7HrdlStjsg02IJSr/+94P9Gkg
         24Mj0DRDhTdJf7XZYf9cTTZhutBw089kNyzDHEeVU4zcrbAwy4PSvRkt84uPF+qPo6Qg
         rf3whcZFVcBZtNHiGT0qtggm6gpmiYjG9wBSp/wmWl4s9Uy2TQodesI4W1sfTvYdKq/V
         zcThUaUoQWhYd1MUwVmrixE7fzfYT+aoCfTp87TGGUdkOkJGSix/MlJWGMS4ZtjixfLj
         8ZXA==
X-Forwarded-Encrypted: i=1; AL+hErE6WuF5FaWmJTZPNbpf3kG75VTW8H3a4DgsT1KHCCjrt8TAOgYPibLHffGDuIFILs0eSZUdQ5HvHGDjdMc/6xMF@lists.infradead.org
X-Gm-Message-State: AB4q+uFkjBts7nl+nmMTyGgVIz5ZsT8TY+1RsRT59S+6PPBFIUa8SZWC
	WmL/8EH/4BJlcCzI4wKj0AjOs++R6R5UIulvEf2iWtEFVe80qGBA405/
X-Gm-Gg: AZFdTZffHSQjtF1iDkebtIKo8t5mf/Eu7ts5IcpdFX9vP06KWtemfv8LVl2lga5eWNB
	v3V2v/0hJ0AhSUm3UrBt/rOvceYx8LM8IZPIw6aheJDZXQ0NOb74VY3JP0sqp6wsYmbUuXXEetI
	qChass3idHLkyAkjjvuWYZ9eFrgREjqJF91M8XJG8ruZ/4hdxRHrtdDAE4dqFMMa/d8LeuMRceF
	RVpKaGyz99EJpko6LGBiKG8aogWt+YtfTd5sfeTZP2PTFYkIypJxBujCd+KKwVr10KtQrIS47M3
	G+JByabfFjThJt9R8zjQ/bI2Jb4Pt4IcFni1hSI1PS2tA0x4Dyt6FHCOuOludHG+K+c7sz96nQW
	wrdGzd35QmX0C2SIUKgsKUcaYaT7ipyvj8ofGTWPdTCe6Ar/j/QpHb3qBCM7/QBPfEEPN7vEa8P
	caQSSNz125w+ZbCnSrQdKejoXXh2HMph0JnCLTMAH1sBj8/POjSYmJIo4hvZmj8Zf+EyitQvwC2
	kgWNAYFC4n3Go5+aHJAvO9TLoIXx5fDTIlCyq5Bstcz03Lz2UGu2Aa3W7vpw7HTDTeiYTjzuXEi
	/cEFu3oPyeJu3mK2HuJhvWG7hnLs5ROJT+sYJXSCpAqJOyJApmX0tCOA
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr13788478f8f.41.1798115405823;
        Thu, 24 Dec 2026 04:30:05 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm15501991f8f.10.2026.12.24.04.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:30:04 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: keep the error of a failed read
Date: Thu, 24 Dec 2026 13:30:03 +0100
Message-ID: <20261224123003.221478-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayt8_a0UDoGJroBl@zenone.zhora.eu>
References: <20261116125940.1368194-1-mehmet.fide@gmail.com> <ayt8_a0UDoGJroBl@zenone.zhora.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_043008_226814_3F003636 
X-CRM114-Status: UNSURE (   7.97  )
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

Hi Andi,

> this issue became visible only after b126097b0327 ("i2c: imx:
> preserve error state in block data length handler"), as the error
> state is now preserved and the next interrupt ends up in the
> default case, hence your patch.

Right, before b126097b0327 the state went to READ_CONTINUE. Thanks.

Mehmet

