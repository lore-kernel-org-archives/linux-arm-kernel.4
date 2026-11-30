Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0838606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZv1hWv8;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XlmnEDSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=; b=zZv1hWv8TuA8mF
	rMJIwiiAMFBYr2a9rRkNJgYYo7J5MyL496Id+UIxrB/63kLfvpzEN0HoZrJEdDPPUEoQ2Z1ENEkL7
	u1RTxgdFnFnwHB/o7ag5Od0BgFWBqUm+CBnWMlGC5nkmZXI4lNRuDOUKz+ITl/4wZBtVnyAiVxbKF
	HxIOEJPddr2GqF9SnM0PyjKdvQh3njQKJnqMLuMEhGYQaoZPZVnD67eX7wYVy87HmUNnLR0ussPUN
	banPWZq+ciWRrMSGKFTgzftS2ijKHYvFQYGZA1r6jpSlAl0d6saC2e9axaM7jFPnL3FXLpdtKzQ+8
	kqPME9XS+zy0WQysJnNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtE-00000003mk9-2Gl6;
	Mon, 30 Nov 2026 08:37:36 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtB-00000003mhu-210w
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:37:36 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48dee593f18so9716713f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027851; x=1796632651; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=XlmnEDSBEfaBadq/WpzDkUJgHxJd8F4g8Swy6BWVde86TkWHsfq4+Mg/4oQOH72lT2
         4mH/l8pSvDD2Vh1b62q17f++N8Wh5L/w57Qp0SWK9+3ZwJwP+UZUnWCUYVURdNb/geea
         3ZYLNzzZni2U1v6wYFQ3XMT0uyWczGHE99qjLCjZyJsspmYN0TJBAzMzfIlOfNIs3Arc
         hcSqG7t7NpSk2Qz5QTzWvbxqieic/RXF9AB92mU60tTDhA0bT+Cea1LIZ5ilhvaei2VC
         TvxXKL5+JPM2htVge1fjYKvph5ehXenLT60CYav07Icfo3RDxlHwJMVqdk65UWAmxdRq
         AFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027851; x=1796632651;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=bqCzEri/pN4YWkpaTkEHi6szWlJfFR/AVMbYv9bf0atuGlD62xBwpAUd/WHfXuDrwF
         FoB7VanWGEEtjyfj6OycakuNPU4zqrTHWg884qtb3ux4K2+Dd/lb3dRfGXrWyj+9uP1n
         aTLcO97CqH/kwNkMfVfgw4vuVcV4YjTI+du0RaE3eMnRIWbcw2m7bN6X3/aI2ER563kf
         HKq2MqS3+1ZW/+YGxuBaKxwoiuKatqtgkI8MZtdbFjr2fDvUabDhp2zod9pN6HFBJfPz
         aboQqFl2wxYb3ZDhAiJTrNfWAgMXMwDNY/NVawMv7VitVgu7myIcUTOI4OsNFCFfncfd
         IWIw==
X-Forwarded-Encrypted: i=1; AL+hErErctDv35JqVKt9+klBGnzWDlSGoUc1A/UABS0nCNsCyQuP+iyyfaqhMJ8QvLYKCU+isOGHt0YLojl/iJGiHizl@lists.infradead.org
X-Gm-Message-State: APuU4Z+FHC6cr4SynYyxXeZYiIiKHO74QjzkQkG1X05w/4WWnqiX9JhK
	lHC7+lgjydPSVl3RNcrkoS7ivAygJD5gEiMVCd/1ajAIRjnBNXeSTJQ6SxvA6Jhs58U=
X-Gm-Gg: AZFdTZeSM1qY3suP0aQEP6oQjUz4s1KjelHGw4h2bonnjoAIpzAh1hZyBrSZErriR+e
	YN6J3K7fQ57im8wKwiURYO7ZlqnzC4J0tHejZfOBpxwxBUoiHrCB/3fG3cfSqAmayhWNu4zEU5T
	3+LYqlnGMbn/BByna8bVUrnTT6rwqfDjbpXDoqZjxahJOTJloIoCQ1fG6KthwfbXO4fCg8Zl6o/
	AFUE/blhuyEmPxzjZgPotB3I9iiGqtb6Ovbv0PBisRNOQ8cTjiQBOOzUIuqSUkCYpvECOcUzYIO
	7pY+58nk+MYQo8I/xuFqNl4RjFm84dZpel+f1cg+QGlvTi5/NQnGaQZvBCj+XNGhmBAjms0M1t+
	j9DN1g+AsiuGvp3afTIUfn6HXadefTEoFJNmCbw5DdZusDHgdoZLBJaafwOdlxr0pc0rub1dG8P
	RXlXOBDHy4pcEzD7rwJsZ0nJmFUIZspecyo+2hD2g43PfpmWjMGEY6gb6XRL7UKpMbx4RObNB4q
	CkZkX/uyhmWINl8K3AvgKO2swNBbBCcjosvlFiI3Jd/2WiSFBDOiRXWvDZZweuZTwDMeLa0gdrI
	5syh1Semz4yblk5lGX7jUHy4kjZ9Jux8vwxYD3Hl8JYBLrJJYOA=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr749435125e9.9.1796027850962;
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, Ulf Hansson <ulfh@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
References: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
Subject: Re: (subset) [PATCH 0/3] Power: Add power domain for A9
Message-Id: <179602785027.1116420.12436969011085611399.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003733_530454_2A592A50 
X-CRM114-Status: GOOD (  11.15  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 22 Jul 2026 08:39:30 +0000, Xianwei Zhao wrote:
> Add power controller driver support for Amlogic A9 SoC.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[3/3] arm64: dts: amlogic: a9: Add power domain controller node
      https://git.kernel.org/amlogic/c/c12d57bbfb3b1e15bdf31f1f7eb931251eec1e1e

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil


