Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ADC606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ekY78y3;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=atvnqEJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=; b=2ekY78y3tD2Xc9
	n+1DEPhz2DGnzGykNrHutV8d6qSj7bRa/udyUYOZgnqKC8jOQoLWC6OAYhooBmbOtH4ngOrRzebKh
	WQ+FAYaeT7uzAc52NsMAbkAaEmFp6/SN2cCymHPnmfZ6IXScJ0RrESkFRuemR+VtEF8u1qrewKv4K
	NMk0Q5lVTjRUcXNVBhcTa7tbVhYmoEs0Vwdq8gDNcC5dgK/1QXoSs1u+xQ0Yyi688B5xsVJicNW8t
	5m9iNqqs0ZkoX0lFYzGaTjg0CDGiQAMvfPOAVZnZycZDLMQFYRAmbYS6+ARr9j5IQorD3p21sBOfz
	zJNBYsvjNHA2H68mdTKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaeo-0000000EPQG-0EOH;
	Thu, 10 Dec 2026 09:41:46 +0000
Received: from mail-pj2-x01.google.com ([2607:f8b0:4864:39::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaei-0000000EPOK-0p60
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:41:44 +0000
Received: by mail-pj2-x01.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so13913605ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895699; x=1797500499; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=atvnqEJ8eAVC551ZrfGKC4Fy9owg+XuSvXgmSNtkQc80OnM5x3M01Fr5Fn3ww7GYcH
         bZjhag/iQGV9OoRI2JJY3cxCipVLxLp19ph4dHl1tLXSx28XyYbmGau3gyUKq11T7Tqr
         kQLLFsZMFX315ZUiQfoXbpb6G/g/kzoA8S2jO0vDvT7WVdBhnvh7G/75Z9bIKmYwsRsj
         32lqaonk3QDOEwKim5Kg4GPaTfNZ+qFGb7kqB2Dh7BeGpaiCViYHSuGUNZ0Fl4Ra+WbY
         BEP49FjAdw000I0RUnAj2nYQKzHIJNCZ2GtMt3i149ANyD+4nyBNCPxB2kl2tKVzg3Ez
         QgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895699; x=1797500499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=1ih2ghZPvZ3NCUtkaKDx5fb2tnqkaGiNwN2hduprGHkOCV9LGldNiHMFbBLTIhCOn0
         G5eoK6jsAaX5mbtc/F4J85uy/HBy7dl5JkuSkw3ATSY/Qv9MQajSASOtNzI9APIUNjv0
         PH6XcO0cPKgTiIXL39CwpJXQbUmkeXfp2GG70zM1wRmvCB+w4xPxotYHiTLQ0Xz86XGL
         Bl+hDDeIPBBjCwO0XXmO6JeGoKuUL8flIHRAhrHZVcKvDPtFQlvmpO/SMSFMVEN3Yqwd
         tmFhoA+khJ6tx8Tw83Ep5WHNvYFk3hZi1vTy+gAx5t61EJDYJspDSMw1IvhfCt3KO/hQ
         hjqQ==
X-Forwarded-Encrypted: i=1; AL+hErG5hMJXUg6th6W82N+nRlxDL/BHCnDVQ45ntjj7IHaFs3uMkap8ONh9XJ+tAG1vThoS+rNurxcZjuWzIhM3eHl7@lists.infradead.org
X-Gm-Message-State: AB4q+uH3yC8HUIJ2v6Jr95k4LKgxq4KPHkL8E/q1Ehfd/+rCAQxuubEc
	tTj4g6X0I0DREYsXtUe3bO4NpEs3QwIwg2/j9asXi4THHGlCZ26hhv5BBRKfBfpWXA==
X-Gm-Gg: AZFdTZfzT5vbiWtCSuBVrk8d3CLzjjiv+uqRVLySU4xDJdRAoMTlsAtdzu788pB1hpS
	havogI9It83hRi8QW/zpN/hTHP5kKoVBuJxNBVy+x5nTXVxow9pHVX7DRXDay/4iveXaZatedVX
	jeo+ibctS+4DI/OWIF9rv4wnGUqgKG/O5WItuFyAvV+gxADrhl1LJfIugQqS9Xs9whZWXwV1+4q
	wokV1eYclQt/9wyFnvd1l8bWoVyZ8nUcQgX/yW/Y0QLXzjxYX64HS3GTC4Jaix042DXiuVg44kE
	B+UklA/eldC6f/3zYrHoYmcc4+Qt3m/nOCrVkCBgmddfXNbd4Wy83gytUa+O/2vKwlgpmD1e0GL
	UgmTdzK8kxnYdKSfrvcteL1a78U4BFCddVphfmQqmT90N4zRrU8lv7rSPMPmAZ0fm2HWmt2VI/R
	kbdsuaQsAqrFlOt8uFC9rQ4lc74eFDJe9o92o2t6K/cnJNIg9HcB3Fb3RHQCTp3X9hI0wZU/qJw
	yH3oRckVomY0jcBGMKCUJtwgsiVV/46smsP+gPXuxckJ7ZK5BXLIzIqWwIxtVITRcz+atWJ/X+J
	0GpO0zvWksRXOX3itMhZZE0Z5If0hBeUONAE9KQDBAKTc5OlvSZh9iI0MK4AiiHagPGyzoBJjVB
	kx/20WmYQz32Mi+YBT/U=
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr63404105ad.56.1796895699038;
        Thu, 10 Dec 2026 01:41:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331931sm35593065ad.11.2026.12.10.01.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:32 +0700
Message-ID: <20261210094132.870763-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014140_542151_FB707CEF 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 17:35:54 +0800, Chen-Yu Tsai wrote:
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.

Hi ChenYu,

That loop is what happens on the BeagleY-AI, and it is what my
onboard_usb_dev series [1] fixes. Maybe you could test it on your
board?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James

