Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D908606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izkZjibl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Eo4Zgp4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=; b=izkZjibl2w1uK8
	hw1U6Sb/aJGGup2hvUJl/q7vEITbl/Bd9j4mIZR0b2HzqMnOOZpH/V9YW8gh2vqHfBc9PYxysJJHo
	IHi1maohS0RVFg7VmXX8qZxwn2xCmcjE5pJ9/thOMYbeUglfCqZHNACRSfr1sp/bSRISgNNSt8Q3I
	IrgyadL68Hgnqpv88r/IcPZa+3BWJfGaHBcGeU6X9tUDt9g2T67sSBMyByfhIAuTcnjT8JxgxWmQW
	/bQ+bDMrWz0VRu0F4oxETqSISmH3rQO8Y8iKg5dGzdvR4gw9IPEZjRL2++4x0UcGWdUCFYiL9Vs7Z
	ThMmqtU9EbdrNMfc7Tfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mG-0000000F8fs-38yq;
	Thu, 03 Dec 2026 15:31:20 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8m9-0000000F8YB-1gfP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:15 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso174701265e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311872; x=1796916672; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=Eo4Zgp4mnUc2h2BT2rhoLixfu/c1uoKry/v9tXx+VVx8CsrZ/Fo48+4pWZj5+tZVn3
         LmYTIlJvXQXcwTVXuBc1pn9NWMozXCAgmMxSSJKOuX+wl3pXBeivVp920pVAfANRHhUx
         XbPG4n9fCRAcwGMKnt4g4MsqIYaf9ESQQN5tCjzAqXOAUm6c5V0NZwKQ3aBGPttd66ta
         mO8kUaG1x/5pH/gSHxVrBInIeDxvJYGmI+NCk3jd4YJQbs/ep4Pclx5WEwcjlRkV0L7R
         28Auf9zfOkFXDg5++7PXjUfaLZlFYxl0tKGlyaEpbr9nSYFW8YhF2hBooG0pEm60YSfW
         S+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311872; x=1796916672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=LzLxiQDgTEEYRrdPMWX0lJHhamv/ELXi/qq0XQL3Rt5sNWtsbucCu4Z6Touxw5183e
         I+ph53S0ngc8DChEd6yL/12FoMaYU6DWz77NfXkUqR6wuPvc35JtggvQtSSjN4J+RVAd
         L77qTwlRTKML8DlOBB7JM0p8zFK0Tx9D/p1NauYqlxUhioU3ZceKlCFom9AlStNB7toK
         oPFJiEg7r4PMpgNtTjyeVSEHdF7BNI3zRCGguyENSykMqnf11sTuuLfQzLl+nv/aGTVf
         EWqgNPR4D/3XAVl8qc0vLh7q5NM33x3uuWltVli2DC/65w9Yejdb3Ts3iq2ZpfyqWx8z
         kZdA==
X-Forwarded-Encrypted: i=1; AL+hErF0m6jMBnYM461nY9yHujkiMyyTK+dlanaxxww36p/RiTlQU2H9ERKdqrfPNvKEY+eZEmv0s7ynsjrVMR6tj1/O@lists.infradead.org
X-Gm-Message-State: APuU4Z9+3MD6i73L4DEGaNcWQGZkandDTTKnlthEZE0zXX0bcrfPlnFY
	5GwanE+onWUxY2Cw3QLDwA2obnHluHjtpvXol+XObP3aLktzs1rSz0rxaUvZDZjE8PY=
X-Gm-Gg: AZFdTZcYUXplxlsNYoVgIaD5QXflq73za71XC526O58326RKEb3Bxhjbud66U1z5pzq
	QGY+0nOGEALK76HiGYJhG9+danf4cR/hi46S9SXkB3E4lIdukfKrDsWWAZHleLOCcSDA7zK8zgb
	saUD+/bPLTR6b8MokgoxUHTss8qB7FKRVASaV1kPd15JSTz9K8ruO0dkW1Jz4uk9UhOP7J1g9T6
	TklbJuIEqlDBlD+/aduPBt0h16t8hvbWb0yuUGTDSsjpguX5CPZW5JS7lH93GsqYZ+P7VB4/tsq
	ft0ZIH9EKbj8tgPHLyoVofAslkdhtCi0ca2klANPmXUfnGzK5ESg11ng90KFCzlqqABR42tzQ49
	cQVPnhN9fSKeE2CV1biZVQwwzlGgWf46P0t6Fiq1+lWTaD2MtauZlnouD8W8XZbltvE+ZoFDCBO
	VG4iqtTW7c+baSmqdXQbLx0hZfADx1tqSHUR1gfMAg6N4FBhYYZUR/FLYPGpio4nGNwb4FbpeUa
	mNIvjlnTJEK2Ley8DFql8mrDXEdHMywkbcxvOCeHGPAnHjiKemggWKeit5Y4KqlpV1+EEi0Eipc
	SVi7g12cjr/6irXNbpjiN2PUjgThh3uVaA6rhD9/luvldVcX
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr868273675e9.34.1796311871517;
        Thu, 03 Dec 2026 07:31:11 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm745762755e9.0.2026.12.03.07.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.11732721321555681254.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3qHT/ipBE3Ok6avOj031aSo5KfzY8JvUgmaRJP8g+k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VayvEF/FI5NiA7ojlsQrmZpEbWnO19g/o3uz9NeF
 E0tvJzQUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImUtDAyrI3V5BGXUZnzw63+
 5KwPzGVp9fbGL1ZuWvzawuhUjqtNA8Mfrkdzrfb8bbt7RuLm1Nc/3aWMrh96UrVuM6939N0ioSe
 CDAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073113_479648_1BF38198 
X-CRM114-Status: UNSURE (   7.84  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:56:18 +0800, Jian Hu <jian.hu@amlogic.com> wrote:
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome


