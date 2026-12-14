Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C35606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uM3jXWvg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQVJ2KLv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A7hsVBSp627rJaqb4017B9D2QNdksf9J5BpU7PWDbg4=; b=uM3jXWvgO/4G7s7g2DYlpkHwCz
	M7DlUZ7lWhTZVo3/REl9vzjeZ4q88DF9b2rKYa/2YvYGnH0ZAgFKmvTe+xnb/4MfmdErAddioBfa+
	JBiRemkovG+HMCwyQSeatPxWv5SfDdd9lf7rDKTtxkEIgqYd2oIeWgA5Q4C2Q+clu3MwO+FeWoZNk
	rvt/Fq1Moux+7bpuVFCY39OZgh6B72J0hTxh/3OhaaPq9LKLP1xZfJs2zCTjR9VtLK4gTrf7nq2KY
	oLYGZ78DAflxpcBu1e+wUn28/42839S0MfZ3+VxgjGMW54u5uxQONwbSRcYLQx0Jf6Sl3PCgTN0FJ
	+GyDWEQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd67X-00000007gGe-1wjQ;
	Mon, 14 Dec 2026 13:29:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd67W-00000007gGY-3hn7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:29:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3B0A743BFB;
	Mon, 14 Dec 2026 13:29:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3CA561F01563;
	Mon, 14 Dec 2026 13:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254978;
	bh=A7hsVBSp627rJaqb4017B9D2QNdksf9J5BpU7PWDbg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AQVJ2KLviFTVYJ5yhnX8qYWocAIGLHn5rSf1x9+oDRogWnuSgms6An77DWUKaf4Kp
	 71Zqg1AKMyfHfWhueVDIQbDVivlYlkPhENZxk4OSxb55EabUrYvAAqtRu4nXHH4TG0
	 LzqRr1NELhLTIDxE7Zz33EHTHHp9LrpqC2oiphJarqVfVW/TwFItwUy0YkuTXZcO3d
	 mikK7+Gno2wKtGn0XALdOmytcxfrREQIwyLHsBcG3Y935giM81xAFxo9P3RXw3qD49
	 yw0jmJHQMdMdvK6rzI5ipR5Ksugzv6WYh/Qnk+YaZD2ioAj5zp8P7OAx5sDrkE/26J
	 nUnuMxU+B2QNQ==
Date: Mon, 14 Dec 2026 14:29:34 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
 <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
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
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:12:25PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> > There are handful of drivers perform the same check in different variations
> > over and over with a potential to make subtle mistakes. Unify the check by
> > providing a new helper and convert a few users as an example.
> 
> Sashiko is clean now. Can we proceed with this version?
>

Yes we can but you sent it three days ago, haven't we talked about
giving me a week to respond before pinging?

Bart

