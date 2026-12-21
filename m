Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49642606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JtjtFq35;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TpFcnrKs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=; b=JtjtFq359Qn9Fj
	lc5TLjrv9jvzxPGZD78SZGJjWRssJefC1/fevoJL4fx+QAGkaXFzX+gBoOKO2haRqG/yUn1WPoGyR
	5q5MycY8mUEMxBek3dov/pEOAdCko2FdoTZKi8VHByDDvxkrZQEwsjUm1XYVhyC3DojmKAZje2M14
	HZeGRYrke5oAflWAtzghxx6XMLHx9Fptjer3fK6rz3IEgffYJmmufx3cqmuFCqniL2mixkbLDhMG9
	3Jd1TzVGxGUPSlLv8ioIL0sDt/JjUeQ6DW1SR3m1Gm8k7NZp3lYritFgX/MxKuajaTLiOAbLadAAT
	ElO3c5N7fM2loLxYsEVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZD7-00000007X6w-3mSv;
	Mon, 21 Dec 2026 08:57:37 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZD5-00000007X6R-3b96
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:57:37 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1320687b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843455; x=1798448255; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=;
        b=TpFcnrKsH8oPxgrEIaU+G0Zs5L/ouVPodV4/JqplqDOgyU0FnA4BwppFv6LPhM7AKD
         fF4TWWU1tvmhvchznZRgAecpuAhtXU7vHNHoz1xfe0b8Nhy3v6ukB3/uRt/Ivq0R69vb
         j1sPX2sneYnsHQGOp7aXV49/UPP2KGESgSnuxiaFySdPyKh9Aa/YtWUvTBX4F/Rl+NdF
         DNAfY/ouBMFBI3VZuTA0HW3uaGkdTC1WtxkQ7eZHhD1+6dTYdWMQRAsLMjbmB1RCmLdB
         /a41VtIEqxgaMi3xaqAiObl5IGV65Jcse6OJGbvdW4qh5YOBTNHFsF0iAEff8xZqb3/N
         cwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843455; x=1798448255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=;
        b=qNL6/lyESMNgMezcJWNBerAtg8YFI8F7dAsKJK2CHz8Iymk02CFR+jy0c+Ad6vfHdZ
         +ZHmg4kf13X2KqxcgJdgb60oYoo0WHJaXwlCDnN8nfhpzgqdoEkqb+Y2s2DDiTPMlj2/
         1Jr7G/cyKsiwKIh8FS3YWv0TBrh1ULqdfQ2Wo+1+5gPW8sS+gvFo5oAZfdJdVZdHkqdu
         QLCj+ayJUV+PjJt+ci/MJmftjOOjYFvclzKAgy1qCYLoHnTM5whu0zmju/QFJSVB4HSW
         hP8IABGmhw7qBVSh0tO0sCkXIgRcfHktneLh1+4jNbpeG3w7fvfM/bAShWRAOBELp5WW
         yAMw==
X-Forwarded-Encrypted: i=1; AL+hErEBUVnCIpb5Lm03K5D9sgGgfSUubHIT24v9JJnvdtPyERcIB4rthwdd6banXqsbF5RlvU5EUJOeNHDx66UVisyR@lists.infradead.org
X-Gm-Message-State: AB4q+uE5duLo7chWtY21U4hmHEyT9aUcRLod3dVto2xB+6s+gWaQQCkz
	DcebJSZIISiVYNtr7hUxBWyz71oimfoyPSsqaAF00ta0hGI+0F9pGvZ1
X-Gm-Gg: AZFdTZcg9fcClWzaQiZrLC63NtG/WNVn7ON7uixgd0cVCpvQGNriPnNIBQlsMh70ucI
	CLFGOwcjTmcl5Tcsj+3Mt18i4gFBXpA0Y4OS96V0toJ8uEcXjFq+N7oiwmQtPV1Sprapv69a3cw
	4MNHuKaA48EFUzXw2Qlz6sIdV5GJqK2tEy7Vl+S9IQPwwVmacBWLAB3mIvyG2UzwRuSmXxWS76n
	DmjIxQs7+OOe2KZul/E7MI5TEKqe6ix9qM/+y5U9lVz3iFWFR98X6wdWe6i8O0w0+g+Z3qX4R91
	rY80nPWTjlmHe2fny+62fYZ5zR0R978KEbRQdG+lGCWCIXOGympWjrE0ukwhJxi8zDzMwuYXbVH
	YZ5mqxvGqmaqQMzlqYxqodN4HHNiuq+btrliww98P3R6BxM3CQcND37enpFWTXlyN+pWH9Jmhww
	k6yC7/qyH/c6kAbBvnxsoC6F79Qb6u8goeqSwr1n31adKRLZglvngoSjexIhVXZi6HqiFvq4du2
	64UWIr4BC1qKGFKJQYrm/wV7ij0ZYvtpUVmTqaAipZXvW8OnkBY/1Haw9dSILkMZ4SDuRQfgbT8
	DCsyyVfo/ypJl2UA8iJs6n5ruBjhM79wgJ1yr6qbwunBXOvKp9m875de0eu80kBPKI4YNLJFajK
	zsXz8s99fdkHoebQ8aYS7+7p6KyFeL90JMQdW
X-Received: by 2002:a05:6a00:92a7:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f246095c81mr3503387b3a.10.1797843454748;
        Mon, 21 Dec 2026 00:57:34 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm4819550b3a.19.2026.12.21.00.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:57:34 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Mon, 21 Dec 2026 17:57:21 +0900
Message-Id: <20261221085721.203830-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213023013.36-1-shxzhaosr@163.com>
References: <20261213023013.36-1-shxzhaosr@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_005735_899563_51961866 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shirong,

Thank you for the patch. I have one small question about the commit
message, if you don't mind.

On Sun, Dec 13, 2026 at 10:30:13AM +0800, Shirong Zhao wrote:
> zero-allocated and scale_factor starts at 8), and the header parser
> accepts a width or height of 0 or 1.  A plain S_FMT(YUV420) right after
> open() therefore reaches the same zero division without any S_SELECTION
> call.

It looks to me like scale_factor starts at 0 rather than 8, because

  #define EXYNOS3250_DEC_SCALE_FACTOR_8_8		0x0

so right after open() the "ct->scale_factor > 2" test would be false.
Could you please check? I may well be missing something.

I think the S_FMT check is still useful, since out_q can become 0 or 1
later, after a compose rectangle has already set a ratio of 4 or 8. It
would only be the description that needs a small update.

I have only read the code and have no hardware to test on.

Best regards,
Hyeonjun

