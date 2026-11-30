Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8AB606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gmtKtszg;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PZ2j286O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=; b=gmtKtszgjnev2B
	I+nKmmXYBKZ0LfePssLcpO03FfLr2y2pA5IVDuozBl6kjnxBVu3Oknx5PWKPj51bSVAxuNBroqkQ7
	yV7fa2J+r8xWU4MnWmdzOT31rPRj9+lEbG8ySj2odv47yZT0EA1UAogO2FO/pia9txYk6gEzfrNGu
	yJEdGQNxuumWtToELJ1JkUA7pumSa61TVcfT3YVWRxf3I/LDk3wylkyvhhuyh0izc/qHFgjLjlrBc
	DJSXIjvAHSmR3RBw4nevQfEyvdgABxdjYO4BkolrzxJOeS0yofvBGYfof6RYZY+KcVjZyVwLQW7FR
	ODSd2F7PWYkDR1xqvUAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtE-00000003mk2-1mLB;
	Mon, 30 Nov 2026 08:37:36 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtB-00000003mi0-2vDG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:37:35 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso624160f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027852; x=1796632652; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=PZ2j286Odd1gwzndIo7TgAehJhDgdXxLz+JqFxW5GH5PrWVxi7UY0oT7NtzFwDuTXs
         4sIB8pMCYlunJkFCqaMbbe8c6y2WyBnS//7NLu/wLhda3QJmPeKfsrQSjVR6Jm6J13tl
         pp3Zy3VVgit0pg+Ks8CZFvk/nxBYVW5ufbYdDkPJGuYBX0diUlS1wlJYzlImGcR52ZoP
         yZgLoxy329e6CTaYUI4xL7pYJQnUmpwWNHiZtb76AAL2oUzZAmx9LQe/5g4SPToKVPtB
         6k01iM9kA3awy8wh9c1U1h2ldgD+vxq11WsB3FQ9dUx3odxo8zKWSq6sQ9LSaNPcPLkH
         2D1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027852; x=1796632652;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=Iq9o4m0MK+oAAu1Pe8f4qNeaCH+cXrFYqIruPnAFVJkLr/MpAu1tu7btX5oKYLbHn+
         2lTQrb4iHXimdUdlVVpmOEVc4OPKH40WcXt9FQq2YomBTbesBWA8SsHjRWEdQN/+52tC
         ohF9Y7pcBX6k6dv59jVE1k+gVR/VbK/gvxo6zeqkp6K6JbS24qBh3uxaB7RuvZq4i2h6
         QNLwrZvAq7Bb/4yHIMdGd+myn2ynUC+xZZlaVOkKefDu88FChP2J+owEKBB+CMvMhgSG
         jTqp9Zy/rxOY5S/pjgCysc/nurf5/WZFzxUn7Fyash075a7NqDmjc7FZPXgcDrt+zPWh
         gyTA==
X-Gm-Message-State: APuU4Z9+8mdaDYliXVG0fizLSwCLrArOSe8v7H9mEk1s07M2vmA1qTFR
	P44CASn7N5B8PIJ7N505vCA8mJKz0HaGOwvRcv5v6+XkTE/iA9mfwedZnJEiXrJaN9M=
X-Gm-Gg: AZFdTZcsCurMWZqP5A1f5Fk3kHHCpGabG2ZaHtS8k2ObJQnexlhlomCKewKUsrvCYNd
	Pg2T0LOgXvqvYT7mssAu91KwBrd1joUOFUtS4bGzfzpNEQO1jskphZEWs8dr5FQeVSngl6zsxIO
	SeE+kLQ3vefI7KUmp5UQLlEp2OOc8PR1VkaUqY4m0JOLQh96aFE+2fINB5gsL3oBzW3NwvM6nW/
	BAEtZpE5YzvOf/ICsW8MA8RJwShUR6U1P+wlzU3+SQ9lpa88I7IcoS3m66iWuSgZqlUK/onrWfo
	tPdsvFyVtvM2o0TaGcj+mnQjo3ofrP/u6FUMA3Tpv5rtfvPBRUBctltuGQwHfDiRB/G8x0gJer4
	7qFiRG0qm1/UqzPv15Rw0ylU/AzMkiLucUUpzqklau2nUiJ/kbwOVxf3jRDt03Y61GrL3OnfH1q
	9OYiH76TDclnxBIyOqGn7XHMUyJgfrEIjXydWLegwLSHuOkay2kYqZ4owjZjLrfsgEwruYUiBDD
	TbpyrCgSRY16qzYbaoyFOwmFjXKp5SQs/91ZCaNXoIuOok2yF62b9nvvj5sVlaBGovlpU80PNBo
	OPMwV6z21if2nFK/Q/uQKclTHB0SfrTdz8yDed48Bq4kC0EQDA==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bb88938dbemr643353085e9.29.1796027851660;
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
References: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
Subject: Re: [PATCH RESEND] arm64: dts: amlogic: a4: fix pinctrl node
Message-Id: <179602785105.1116420.7950218215010422992.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003733_766979_CAC748A4 
X-CRM114-Status: GOOD (  10.35  )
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

On Mon, 23 Nov 2026 08:24:53 +0000, Xianwei Zhao wrote:
> Fix incorrect pinctrl device reference when adding GPIO to pinctrl device.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: a4: fix pinctrl node
      https://git.kernel.org/amlogic/c/07b8e17a918f477b7c0bfead5a34ad84352c6608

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


